<?php

namespace App\Services;

use App\Exceptions\ApiException;
use App\Support\Parametros;
use App\Support\Tiempo;
use Carbon\CarbonImmutable;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;

/**
 * M04 · Ciclo de vida de la cita: crear, transicionar (RN-10), cancelar (RN-06),
 * reprogramar, check-in. Toda escritura va en transacción: en SQLite el modo IMMEDIATE
 * serializa las reservas; lockForUpdate() aplica si se migra a MySQL.
 */
class CitaService
{
    public function __construct(
        private DisponibilidadService $disp,
        private OrdenService $ordenes,
        private NotificacionService $avisos,
        private AuditoriaService $auditoria,
    ) {}

    /**
     * @param  array  $d  paciente_id, servicio_id, modalidad, inicio (ISO), fisioterapeuta_id?, fisio_elegido?,
     *                    consultorio_id?, direccion_id?, centro_hospitalario_id?, habitacion?, plan_id?, notas?,
     *                    duracion_min?, estado?, reserva_expira_en?
     * @return object fila de `citas`
     */
    public function crear(array $d, int $actorId, string $canal, bool $portal = false, bool $conOrden = true, bool $avisar = true): object
    {
        return DB::transaction(function () use ($d, $actorId, $canal, $portal, $conOrden, $avisar) {
            $servicio = DB::table('servicios')->where('id', $d['servicio_id'])->where('activo', true)->first()
                ?? throw ApiException::regla('SERVICIO_NO_DISPONIBLE', 'El servicio no existe o está inactivo.');

            $inicio = Tiempo::utc($d['inicio'])->setSecond(0);
            $buffer = $this->disp->bufferDe($d['modalidad']);
            $c = [
                'paciente_id' => (int) $d['paciente_id'],
                'servicio_id' => (int) $servicio->id,
                'modalidad' => $d['modalidad'],
                'fisioterapeuta_id' => isset($d['fisioterapeuta_id']) ? (int) $d['fisioterapeuta_id'] : null,
                'consultorio_id' => $d['consultorio_id'] ?? null,
                'inicio' => $inicio,
                'fin' => $inicio->addMinutes((int) ($d['duracion_min'] ?? $servicio->duracion_min)),
                'buffer_antes_min' => $buffer,
                'buffer_despues_min' => $buffer,
            ];

            DB::table('pacientes')->where('id', $c['paciente_id'])->lockForUpdate()->first()
                ?? throw ApiException::regla('PACIENTE_INVALIDO', 'El paciente no existe.');

            if (! $c['fisioterapeuta_id']) {
                $c['fisioterapeuta_id'] = $this->disp->asignarFisio($c, $portal);   // RN-16
                $d['fisio_elegido'] = false;
            }
            DB::table('fisioterapeutas')->where('id', $c['fisioterapeuta_id'])->lockForUpdate()->first();

            if ($c['modalidad'] === 'CLINICA' && empty($c['consultorio_id'])) {
                $c['consultorio_id'] = $this->disp->consultorioLibre($c['inicio'], $c['fin'])
                    ?? throw ApiException::conflicto('CITA_TRASLAPE', 'No hay consultorios libres en ese horario.', ['recurso' => 'CONSULTORIO']);
            }
            if ($c['modalidad'] === 'DOMICILIO') {
                $this->validarDireccion($c['paciente_id'], $d['direccion_id'] ?? null);
            }
            if ($c['modalidad'] === 'HOSPITAL' && empty($d['centro_hospitalario_id'])) {
                throw ApiException::regla('LUGAR_REQUERIDO', 'Indique el centro hospitalario.');
            }

            $this->disp->validar($c);

            $id = DB::table('citas')->insertGetId([
                'codigo_reserva' => $this->codigoReserva(),
                'paciente_id' => $c['paciente_id'],
                'fisioterapeuta_id' => $c['fisioterapeuta_id'],
                'servicio_id' => $c['servicio_id'],
                'modalidad' => $c['modalidad'],
                'plan_id' => $d['plan_id'] ?? null,
                'consultorio_id' => $c['modalidad'] === 'CLINICA' ? $c['consultorio_id'] : null,
                'direccion_id' => $c['modalidad'] === 'DOMICILIO' ? $d['direccion_id'] : null,
                'centro_hospitalario_id' => $c['modalidad'] === 'HOSPITAL' ? $d['centro_hospitalario_id'] : null,
                'habitacion' => $d['habitacion'] ?? null,
                'inicio' => Tiempo::db($c['inicio']),
                'fin' => Tiempo::db($c['fin']),
                'buffer_antes_min' => $c['buffer_antes_min'],
                'buffer_despues_min' => $c['buffer_despues_min'],
                'estado' => $d['estado'] ?? 'PROGRAMADA',
                'canal_reserva' => $canal,
                'fisio_elegido' => (bool) ($d['fisio_elegido'] ?? false),
                'reserva_expira_en' => $d['reserva_expira_en'] ?? null,
                'cita_origen_id' => $d['cita_origen_id'] ?? null,
                'notas' => $d['notas'] ?? null,
                'creado_por' => $actorId,
                'created_at' => now(), 'updated_at' => now(),
            ]);
            $this->historial($id, null, $d['estado'] ?? 'PROGRAMADA', $actorId, 'Cita creada');

            $cita = DB::table('citas')->find($id);
            if ($conOrden) {
                $this->ordenes->crearParaCita($cita, $actorId, $canal);
            }
            $this->auditoria->registrar('CREATE', 'citas', $id, null, (array) $cita, $actorId);
            if ($avisar) {
                $this->avisos->citaCreada($id);   // correo + avisos, al confirmar la transacción
            }

            return $cita;
        });
    }

    /**
     * RF-20 · Serie de citas (p. ej. lunes, miércoles y viernes a las 10:00 hasta completar 10 sesiones).
     * Cada ocurrencia se valida por separado: las que chocan se informan y las demás se crean.
     * Se avisa al paciente una sola vez (con la primera cita) para no llenarle el correo.
     *
     * @param  array  $base  mismos campos que crear(), sin 'inicio'
     * @return array{creadas: array, fallidas: array}
     */
    public function crearSerie(array $base, string $fechaInicio, string $hora, array $diasSemana, int $sesiones, int $actorId, string $canal): array
    {
        $creadas = [];
        $fallidas = [];
        $fecha = CarbonImmutable::parse($fechaInicio, Tiempo::ZONA);
        $limite = $fecha->addDays(180);

        while (count($creadas) < $sesiones && $fecha <= $limite) {
            if (in_array($fecha->dayOfWeekIso, $diasSemana, true)) {
                $inicio = CarbonImmutable::parse("{$fecha->toDateString()} {$hora}", Tiempo::ZONA)->utc();
                try {
                    $cita = $this->crear($base + ['inicio' => $inicio->toIso8601ZuluString()], $actorId, $canal, false, true, false);
                    $creadas[] = ['fecha' => $fecha->toDateString(), 'citaId' => $cita->id, 'inicio' => Tiempo::iso($cita->inicio)];
                } catch (ApiException $e) {
                    $fallidas[] = ['fecha' => $fecha->toDateString(), 'codigo' => $e->codigo, 'motivo' => $e->getMessage()];
                }
            }
            $fecha = $fecha->addDay();
        }

        if ($creadas) {
            $this->avisos->citaCreada($creadas[0]['citaId']);
            foreach (array_slice($creadas, 1) as $c) {
                $this->avisos->programarRecordatorios($c['citaId']);
            }
        }

        return ['creadas' => $creadas, 'fallidas' => $fallidas];
    }

    /** RN-10: valida la transición contra la tabla transiciones_estado_cita. */
    public function transicionar(int $citaId, string $hacia, ?int $actorId, ?string $comentario = null, ?int $version = null): object
    {
        $cita = DB::table('citas')->where('id', $citaId)->lockForUpdate()->first() ?? abort(404);

        if ($version !== null && (int) $cita->version !== $version) {
            throw ApiException::conflicto('VERSION_CONFLICTO', 'La cita fue modificada por otra persona. Recargue.');
        }
        $permitida = DB::table('transiciones_estado_cita')->where(['desde' => $cita->estado, 'hasta' => $hacia])->exists();
        if (! $permitida) {
            throw ApiException::conflicto('TRANSICION_INVALIDA', "No se puede pasar de {$cita->estado} a {$hacia}.",
                ['desde' => $cita->estado, 'hacia' => $hacia]);
        }

        if (! in_array($hacia, NotificacionService::ACTIVAS, true)) {
            $this->avisos->cancelarRecordatorios($citaId);   // ya no aplica recordar
        }
        DB::table('citas')->where('id', $citaId)->update([
            'estado' => $hacia,
            'reserva_expira_en' => $hacia === 'PENDIENTE_PAGO' ? $cita->reserva_expira_en : null,
            'version' => $cita->version + 1,
            'updated_at' => now(),
        ]);
        $this->historial($citaId, $cita->estado, $hacia, $actorId, $comentario);
        $this->auditoria->registrar('UPDATE', 'citas', $citaId, ['estado' => $cita->estado], ['estado' => $hacia], $actorId);

        return DB::table('citas')->find($citaId);
    }

    /** RN-06: cancelación con motivo; tardía si faltan menos de N horas. */
    public function cancelar(int $citaId, int $motivoId, string $canceladoPor, ?string $detalle, ?int $actorId): object
    {
        return DB::transaction(function () use ($citaId, $motivoId, $canceladoPor, $detalle, $actorId) {
            $cita = DB::table('citas')->find($citaId) ?? abort(404);
            $limite = Tiempo::ahora()->addHours(Parametros::int('cancelacion_sin_penalidad_h', 24));
            $esTardia = $canceladoPor === 'PACIENTE'
                && $cita->estado !== 'PENDIENTE_PAGO'
                && CarbonImmutable::parse($cita->inicio, 'UTC') < $limite;

            $cita = $this->transicionar($citaId, 'CANCELADA', $actorId, $detalle);
            DB::table('cita_cancelaciones')->insert([
                'cita_id' => $citaId, 'motivo_id' => $motivoId, 'detalle' => $detalle,
                'cancelado_por' => $canceladoPor, 'es_tardia' => $esTardia, 'usuario_id' => $actorId,
            ]);
            $this->ordenes->procesarCancelacion($citaId, $esTardia);
            $this->avisos->citaCancelada($citaId, $canceladoPor);

            return $cita;
        });
    }

    /** Reprogramar = nueva cita vinculada; la original queda REPROGRAMADA. La orden pasa a la nueva cita. */
    public function reprogramar(int $citaId, string $nuevoInicio, ?int $fisioId, ?int $consultorioId, int $actorId): object
    {
        return DB::transaction(function () use ($citaId, $nuevoInicio, $fisioId, $consultorioId, $actorId) {
            $o = DB::table('citas')->find($citaId) ?? abort(404);
            if (! DB::table('transiciones_estado_cita')->where(['desde' => $o->estado, 'hasta' => 'REPROGRAMADA'])->exists()) {
                throw ApiException::conflicto('TRANSICION_INVALIDA', "No se puede reprogramar una cita {$o->estado}.");
            }
            $duracion = CarbonImmutable::parse($o->inicio)->diffInMinutes(CarbonImmutable::parse($o->fin));

            // Se marca primero la original para que no choque consigo misma
            $this->transicionar($citaId, 'REPROGRAMADA', $actorId, 'Reprogramada');

            $nueva = $this->crear([
                'paciente_id' => $o->paciente_id,
                'servicio_id' => $o->servicio_id,
                'modalidad' => $o->modalidad,
                'inicio' => $nuevoInicio,
                'duracion_min' => (int) $duracion,
                'fisioterapeuta_id' => $fisioId ?? $o->fisioterapeuta_id,
                'fisio_elegido' => (bool) $o->fisio_elegido,
                'consultorio_id' => $o->modalidad === 'CLINICA' ? $consultorioId : null,
                'direccion_id' => $o->direccion_id,
                'centro_hospitalario_id' => $o->centro_hospitalario_id,
                'habitacion' => $o->habitacion,
                'plan_id' => $o->plan_id,
                'notas' => $o->notas,
                'cita_origen_id' => $o->id,
            ], $actorId, $o->canal_reserva, false, false, false);

            DB::table('orden_detalles')->where('cita_id', $o->id)->update(['cita_id' => $nueva->id]);
            $this->avisos->citaReprogramada($nueva->id, $o->id);

            return $nueva;
        });
    }

    /** Llegada del paciente (no cambia el estado; habilita "iniciar"). */
    public function checkIn(int $citaId, int $actorId): void
    {
        $cita = DB::table('citas')->find($citaId) ?? abort(404);
        if (! in_array($cita->estado, ['PROGRAMADA', 'CONFIRMADA'], true)) {
            throw ApiException::conflicto('TRANSICION_INVALIDA', "No se puede registrar llegada a una cita {$cita->estado}.");
        }
        DB::table('cita_asistencias')->updateOrInsert(['cita_id' => $citaId], [
            'check_in_at' => Tiempo::db(Tiempo::ahora()), 'registrado_por' => $actorId,
        ]);
    }

    public function historial(int $citaId, ?string $de, string $a, ?int $actorId, ?string $comentario): void
    {
        DB::table('cita_historial')->insert([
            'cita_id' => $citaId, 'estado_anterior' => $de, 'estado_nuevo' => $a,
            'usuario_id' => $actorId, 'comentario' => $comentario,
        ]);
    }

    private function validarDireccion(int $pacienteId, ?int $direccionId): void
    {
        $persona = DB::table('pacientes')->where('id', $pacienteId)->value('persona_id');
        $ok = $direccionId && DB::table('direcciones')->where(['id' => $direccionId, 'persona_id' => $persona, 'activo' => true])->exists();
        if (! $ok) {
            throw ApiException::regla('LUGAR_REQUERIDO', 'Indique una dirección válida del paciente para la visita a domicilio.');
        }
    }

    private function codigoReserva(): string
    {
        do {
            $codigo = Str::upper(Str::random(8));
            $codigo = strtr($codigo, ['O' => '8', 'I' => '7', 'L' => '4', '0' => '9', '1' => '2']);   // sin caracteres ambiguos
        } while (DB::table('citas')->where('codigo_reserva', $codigo)->exists());

        return $codigo;
    }
}
