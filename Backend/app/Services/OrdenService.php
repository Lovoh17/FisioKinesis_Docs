<?php

namespace App\Services;

use App\Exceptions\ApiException;
use App\Support\Tiempo;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;

/** M08 · Órdenes, cobros y reembolsos (RF-26, RF-48, RN-16, RN-21, RN-22). */
class OrdenService
{
    /** Crea la orden de una cita: línea de sesión + recargo si el fisio fue elegido (RN-16). */
    public function crearParaCita(object $cita, int $actorId, string $canal): int
    {
        $precio = TarifaService::precio($cita->servicio_id, $cita->modalidad);
        if ($precio === null) {
            throw ApiException::regla('SIN_PRECIO', 'El servicio no tiene precio vigente para esa modalidad.');
        }

        $ordenId = DB::table('ordenes')->insertGetId([
            'numero' => 'TMP-'.Str::upper(Str::random(12)),
            'paciente_id' => $cita->paciente_id,
            'estado' => 'ABIERTA',
            'canal' => $canal,
            'creado_por' => $actorId,
            'created_at' => now(), 'updated_at' => now(),
        ]);
        DB::table('ordenes')->where('id', $ordenId)->update([
            'numero' => sprintf('ORD-%s-%06d', Tiempo::local(Tiempo::ahora())->year, $ordenId),
        ]);

        $servicio = DB::table('servicios')->where('id', $cita->servicio_id)->value('nombre');
        $modalidad = DB::table('modalidades')->where('codigo', $cita->modalidad)->value('nombre');
        DB::table('orden_detalles')->insert([
            'orden_id' => $ordenId, 'concepto' => 'SESION', 'cita_id' => $cita->id,
            'descripcion' => "{$servicio} ({$modalidad})", 'cantidad' => 1, 'precio_unitario' => $precio,
        ]);

        if ($cita->fisio_elegido) {
            $recargo = TarifaService::recargo($cita->fisioterapeuta_id);
            if ($recargo > 0) {
                $f = DB::table('fisioterapeutas as f')->join('personas as p', 'p.id', '=', 'f.persona_id')
                    ->where('f.id', $cita->fisioterapeuta_id)->first(['f.titulo', 'p.nombres', 'p.apellidos']);
                $nombre = "{$f->titulo} {$f->nombres} {$f->apellidos}";
                DB::table('orden_detalles')->insert([
                    'orden_id' => $ordenId, 'concepto' => 'RECARGO_ELECCION_FISIO', 'cita_id' => $cita->id,
                    'descripcion' => "Elección de fisioterapeuta: {$nombre}", 'cantidad' => 1, 'precio_unitario' => $recargo,
                ]);
            }
        }

        return $ordenId;
    }

    public function saldo(int $ordenId): object
    {
        return DB::table('v_orden_saldo')->where('orden_id', $ordenId)->first();
    }

    public function ordenDeCita(int $citaId): ?int
    {
        return DB::table('orden_detalles')->where('cita_id', $citaId)->value('orden_id');
    }

    /** Cobro en caja (efectivo, POS, transferencia). El pago en línea va por el portal. */
    public function registrarPago(int $ordenId, string $metodo, float $monto, ?string $referencia, int $actorId): int
    {
        $m = DB::table('metodos_pago')->where('codigo', $metodo)->where('activo', true)->first();
        if (! $m || $m->en_linea) {
            throw ApiException::regla('METODO_INVALIDO', 'Método de pago no válido en caja.');
        }
        $s = $this->saldo($ordenId);
        if ($s->estado !== 'ABIERTA') {
            throw ApiException::conflicto('ORDEN_CERRADA', 'La orden no admite pagos.');
        }
        if ($monto - (float) $s->saldo > 0.004) {
            throw ApiException::regla('MONTO_EXCEDE_SALDO', 'El monto supera el saldo pendiente.', ['saldo' => round((float) $s->saldo, 2)]);
        }

        return DB::table('pagos')->insertGetId([
            'orden_id' => $ordenId, 'metodo' => $metodo, 'monto' => round($monto, 2), 'estado' => 'APROBADO',
            'referencia' => $referencia, 'registrado_por' => $actorId, 'pagado_at' => now(),
            'created_at' => now(), 'updated_at' => now(),
        ]);
    }

    /**
     * Al cancelar una cita: si se canceló a tiempo, los pagos en línea se reembolsan (simulado, RN-21)
     * y la orden se anula. Si fue tardía, el pago se conserva.
     */
    public function procesarCancelacion(int $citaId, bool $esTardia): void
    {
        $ordenId = $this->ordenDeCita($citaId);
        if (! $ordenId) {
            return;
        }
        $aprobados = DB::table('pagos')->where('orden_id', $ordenId)->where('estado', 'APROBADO')->get();

        if ($esTardia && $aprobados->isNotEmpty()) {
            return;   // política: la cancelación tardía no se reembolsa
        }

        foreach ($aprobados as $p) {
            if ($p->metodo === 'TARJETA_ONLINE') {
                $auth = DB::table('transacciones_simuladas')->where('pago_id', $p->id)->where('resultado', 'APROBADA')->first();
                DB::table('pagos')->where('id', $p->id)->update(['estado' => 'REEMBOLSADO', 'updated_at' => now()]);
                if ($auth) {
                    DB::table('transacciones_simuladas')->insert([
                        'pago_id' => $p->id, 'tipo' => 'REEMBOLSO', 'marca' => $auth->marca, 'ultimos4' => $auth->ultimos4,
                        'titular' => $auth->titular, 'resultado' => 'APROBADA', 'codigo_respuesta' => '00',
                        'codigo_autorizacion' => Str::upper(Str::random(6)), 'mensaje' => 'Reembolso simulado aprobado.',
                    ]);
                }
            }
        }

        $quedanAprobados = DB::table('pagos')->where('orden_id', $ordenId)->where('estado', 'APROBADO')->exists();
        if (! $quedanAprobados) {
            DB::table('ordenes')->where('id', $ordenId)->update(['estado' => 'ANULADA', 'updated_at' => now()]);
        }
    }
}
