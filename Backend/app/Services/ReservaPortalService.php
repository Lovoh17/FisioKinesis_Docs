<?php

namespace App\Services;

use App\Exceptions\ApiException;
use App\Models\Usuario;
use App\Services\Pagos\PasarelaPagoInterface;
use App\Support\Parametros;
use App\Support\Tiempo;
use Carbon\CarbonImmutable;
use Illuminate\Support\Facades\DB;

/** M09 + M10 · Reserva en línea y pago simulado (RN-15 a RN-18, RN-21). */
class ReservaPortalService
{
    public const MAX_INTENTOS_PAGO = 3;

    public function __construct(
        private CitaService $citas,
        private OrdenService $ordenes,
        private DisponibilidadService $disp,
        private PasarelaPagoInterface $pasarela,
        private NotificacionService $avisos,
    ) {}

    public function pacienteDe(Usuario $u): object
    {
        return DB::table('pacientes')->where('persona_id', $u->persona_id)->where('activo', true)->first()
            ?? throw ApiException::prohibido('La cuenta no tiene un expediente de paciente.');
    }

    /** @param array{servicioId:int, modalidad:string, fisioterapeutaId:?int, inicio:string, pago:string, direccionId:?int} $d */
    public function reservar(Usuario $u, array $d): array
    {
        $paciente = $this->pacienteDe($u);
        $inicio = Tiempo::utc($d['inicio']);

        // RN-17: ventana de reserva, servicio y fisio habilitados, máximo de citas activas
        $min = Tiempo::ahora()->addHours(Parametros::int('reserva_anticipacion_min_h', 2));
        $max = Tiempo::ahora()->addDays(Parametros::int('reserva_anticipacion_max_d', 60));
        if ($inicio < $min || $inicio > $max) {
            throw ApiException::regla('FUERA_DE_VENTANA', 'Solo se puede reservar con al menos 2 horas y hasta 60 días de anticipación.');
        }
        if (! DB::table('servicios')->where(['id' => $d['servicioId'], 'reservable_online' => true, 'activo' => true])->exists()) {
            throw ApiException::regla('SERVICIO_NO_DISPONIBLE', 'Este servicio no se puede reservar en línea.');
        }
        if (! empty($d['fisioterapeutaId']) && ! DB::table('fisioterapeutas')->where(['id' => $d['fisioterapeutaId'], 'acepta_reserva_online' => true])->exists()) {
            throw ApiException::regla('FISIO_NO_DISPONIBLE', 'Este fisioterapeuta no recibe reservas en línea.');
        }
        $activas = $this->disp->citasActivas()->where('paciente_id', $paciente->id)
            ->where('inicio', '>', Tiempo::db(Tiempo::ahora()))->count();
        if ($activas >= 3) {
            throw ApiException::regla('LIMITE_CITAS', 'Ya tiene 3 citas activas. Cancele o asista a una antes de reservar otra.');
        }
        if (\App\Support\Presentador::noShows($paciente->id) >= Parametros::int('no_show_limite', 3)) {
            throw ApiException::regla('RESERVA_BLOQUEADA', 'Por inasistencias recientes, reserve llamando a la clínica.');
        }

        $online = $d['pago'] === 'ONLINE';
        $retencion = Parametros::int('reserva_retencion_min', 10);

        $cita = $this->citas->crear([
            'paciente_id' => $paciente->id,
            'servicio_id' => $d['servicioId'],
            'modalidad' => $d['modalidad'],
            'inicio' => $d['inicio'],
            'fisioterapeuta_id' => $d['fisioterapeutaId'] ?? null,
            'fisio_elegido' => ! empty($d['fisioterapeutaId']),
            'direccion_id' => $d['direccionId'] ?? null,
            'estado' => $online ? 'PENDIENTE_PAGO' : 'PROGRAMADA',
            'reserva_expira_en' => $online ? Tiempo::db(Tiempo::ahora()->addMinutes($retencion)) : null,
        ], $u->id, 'PORTAL', true);

        return [
            'cita' => \App\Support\Presentador::cita($cita->id),
            'orden' => \App\Support\Presentador::orden($this->ordenes->ordenDeCita($cita->id)),
            'expiraEn' => Tiempo::iso($cita->reserva_expira_en),
        ];
    }

    /** Pago con tarjeta simulada. Lanza 402 si se rechaza (el intento queda registrado). */
    public function pagar(Usuario $u, int $ordenId, array $tarjeta): array
    {
        $paciente = $this->pacienteDe($u);
        $orden = DB::table('ordenes')->where(['id' => $ordenId, 'paciente_id' => $paciente->id])->first() ?? abort(404);
        $citaId = DB::table('orden_detalles')->where('orden_id', $ordenId)->whereNotNull('cita_id')->value('cita_id');
        $cita = DB::table('citas')->find($citaId);

        if ($cita && $cita->estado === 'PENDIENTE_PAGO' && CarbonImmutable::parse($cita->reserva_expira_en, 'UTC')->lte(Tiempo::ahora())) {
            $this->expirar($cita->id);
            throw ApiException::conflicto('RESERVA_EXPIRADA', 'Se venció el tiempo para pagar. El horario fue liberado; reserve de nuevo.');
        }
        $saldo = $this->ordenes->saldo($ordenId);
        if ($orden->estado !== 'ABIERTA' || (float) $saldo->saldo <= 0.004) {
            throw ApiException::conflicto('ORDEN_CERRADA', 'La orden no tiene saldo pendiente.');
        }
        $rechazos = DB::table('pagos')->where('orden_id', $ordenId)->where('estado', 'RECHAZADO')->count();
        if ($rechazos >= self::MAX_INTENTOS_PAGO) {
            throw ApiException::regla('INTENTOS_AGOTADOS', 'Se agotaron los intentos de pago en línea. Puede pagar en la clínica.');
        }

        $monto = round((float) $saldo->saldo, 2);
        $r = $this->pasarela->autorizar($monto, $tarjeta['numero'], (int) $tarjeta['mesVence'], (int) $tarjeta['anioVence'], $tarjeta['cvv'], $tarjeta['titular']);

        $pagoId = DB::transaction(function () use ($ordenId, $monto, $r, $tarjeta, $cita, $u) {
            $pagoId = DB::table('pagos')->insertGetId([
                'orden_id' => $ordenId, 'metodo' => 'TARJETA_ONLINE', 'monto' => $monto,
                'estado' => $r['resultado'] === 'APROBADA' ? 'APROBADO' : 'RECHAZADO',
                'referencia' => $r['autorizacion'], 'registrado_por' => null,
                'pagado_at' => $r['resultado'] === 'APROBADA' ? now() : null,
                'created_at' => now(), 'updated_at' => now(),
            ]);
            DB::table('transacciones_simuladas')->insert([
                'pago_id' => $pagoId, 'tipo' => 'AUTORIZACION', 'marca' => $r['marca'], 'ultimos4' => $r['ultimos4'],
                'titular' => mb_substr(trim($tarjeta['titular']), 0, 80), 'resultado' => $r['resultado'],
                'codigo_respuesta' => $r['codigo'], 'codigo_autorizacion' => $r['autorizacion'], 'mensaje' => $r['mensaje'],
            ]);
            if ($r['resultado'] === 'APROBADA' && $cita) {
                $eraRetencion = $cita->estado === 'PENDIENTE_PAGO';
                if ($eraRetencion) {
                    $this->citas->transicionar($cita->id, 'PROGRAMADA', $u->id, 'Pago en línea aprobado');
                }
                $this->avisos->pagoAprobado($cita->id, $pagoId, $eraRetencion);
            }

            return $pagoId;
        });

        if ($r['resultado'] !== 'APROBADA') {
            throw new ApiException('PAGO_RECHAZADO', $r['mensaje'], 402, [
                'codigoRespuesta' => $r['codigo'],
                'intentosRestantes' => max(0, self::MAX_INTENTOS_PAGO - $rechazos - 1),
            ]);
        }

        return [
            'comprobante' => [
                'pagoId' => $pagoId, 'autorizacion' => $r['autorizacion'], 'marca' => $r['marca'],
                'ultimos4' => $r['ultimos4'], 'monto' => $monto, 'fecha' => Tiempo::iso(Tiempo::db(Tiempo::ahora())),
                'aviso' => 'Pago simulado: no se realizó ningún cobro real.',
            ],
            'orden' => \App\Support\Presentador::orden($ordenId),
            'cita' => $cita ? \App\Support\Presentador::cita($cita->id) : null,
        ];
    }

    public function cancelar(Usuario $u, int $citaId, ?int $motivoId, ?string $detalle): array
    {
        $paciente = $this->pacienteDe($u);
        $cita = DB::table('citas')->where(['id' => $citaId, 'paciente_id' => $paciente->id])->first() ?? abort(404);
        $motivo = $motivoId ?? DB::table('motivos_cancelacion')->where('nombre', 'Otro')->value('id');

        $this->citas->cancelar($cita->id, $motivo, 'PACIENTE', $detalle, $u->id);

        return \App\Support\Presentador::cita($cita->id) + [
            'cancelacion' => DB::table('cita_cancelaciones')->where('cita_id', $cita->id)->first(),
        ];
    }

    /** RN-15: libera las retenciones vencidas. Lo llama el scheduler cada minuto. */
    public function expirarRetenciones(): int
    {
        $ids = DB::table('citas')->where('estado', 'PENDIENTE_PAGO')
            ->where('reserva_expira_en', '<=', Tiempo::db(Tiempo::ahora()))->pluck('id');
        foreach ($ids as $id) {
            $this->expirar($id);
        }

        return $ids->count();
    }

    private function expirar(int $citaId): void
    {
        DB::transaction(function () use ($citaId) {
            $this->citas->transicionar($citaId, 'EXPIRADA', null, 'Retención de pago vencida');
            if ($ordenId = $this->ordenes->ordenDeCita($citaId)) {
                DB::table('ordenes')->where('id', $ordenId)->where('estado', 'ABIERTA')->update(['estado' => 'EXPIRADA', 'updated_at' => now()]);
            }
        });
    }
}
