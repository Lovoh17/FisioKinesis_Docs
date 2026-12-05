<?php

namespace App\Support;

use App\Services\TarifaService;
use Illuminate\Support\Facades\DB;

/** Formatos JSON (camelCase) compartidos por varios controladores. */
final class Presentador
{
    public static function fisio(int $id): array
    {
        $f = DB::table('fisioterapeutas as f')->join('personas as p', 'p.id', '=', 'f.persona_id')
            ->where('f.id', $id)->select('f.*', 'p.nombres', 'p.apellidos')->first();

        return [
            'id' => $f->id,
            'nombre' => "{$f->titulo} {$f->nombres} {$f->apellidos}",
            'biografia' => $f->biografia,
            'fotoUrl' => $f->foto_url,
            'color' => $f->color_agenda,
            'atiendeDomicilio' => (bool) $f->atiende_domicilio,
            'aceptaReservaOnline' => (bool) $f->acepta_reserva_online,
            'activo' => (bool) $f->activo,
            'especialidades' => DB::table('fisioterapeuta_especialidad as fe')->join('especialidades as e', 'e.id', '=', 'fe.especialidad_id')
                ->where('fe.fisioterapeuta_id', $id)->orderBy('e.nombre')->pluck('e.nombre')->all(),
            'servicios' => DB::table('fisioterapeuta_servicio')->where('fisioterapeuta_id', $id)->orderBy('servicio_id')->pluck('servicio_id')->map(fn ($v) => (int) $v)->all(),
            'recargoEleccion' => TarifaService::recargo($id),
        ];
    }

    public static function cita(int $id): array
    {
        $c = DB::table('v_agenda')->where('id', $id)->first();
        $raw = DB::table('citas')->where('id', $id)->first();
        $orden = DB::table('orden_detalles as d')->join('v_orden_saldo as s', 's.orden_id', '=', 'd.orden_id')
            ->where('d.cita_id', $id)->select('s.*')->first();

        return [
            'id' => $c->id,
            'codigoReserva' => $c->codigo_reserva,
            'estado' => $c->estado,
            'color' => $c->color,
            'inicio' => Tiempo::iso($c->inicio),
            'fin' => Tiempo::iso($c->fin),
            'bloqueoInicio' => Tiempo::iso($c->bloqueo_inicio),
            'bloqueoFin' => Tiempo::iso($c->bloqueo_fin),
            'modalidad' => $c->modalidad,
            'consultorioId' => $c->consultorio_id,
            'direccionId' => $raw->direccion_id,
            'centroHospitalarioId' => $raw->centro_hospitalario_id,
            'servicioId' => $raw->servicio_id,
            'servicio' => $c->servicio,
            'fisioterapeutaId' => $c->fisioterapeuta_id,
            'fisioterapeuta' => $c->fisioterapeuta,
            'fisioElegido' => (bool) $c->fisio_elegido,
            'pacienteId' => $c->paciente_id,
            'paciente' => $c->paciente,
            'planId' => $raw->plan_id,
            'canalReserva' => $c->canal_reserva,
            'reservaExpiraEn' => Tiempo::iso($raw->reserva_expira_en),
            'citaOrigenId' => $raw->cita_origen_id,
            'notas' => $raw->notas,
            'version' => $raw->version,
            'orden' => $orden ? self::saldo($orden) : null,
        ];
    }

    public static function saldo(object $s): array
    {
        return [
            'id' => $s->orden_id,
            'numero' => $s->numero,
            'estado' => $s->estado,
            'total' => round((float) $s->total, 2),
            'pagado' => round((float) $s->pagado, 2),
            'saldo' => round((float) $s->saldo, 2),
        ];
    }

    public static function orden(int $id): array
    {
        $s = DB::table('v_orden_saldo')->where('orden_id', $id)->first();

        $pac = $s->paciente_id ? DB::table('pacientes as pa')->join('personas as pe', 'pe.id', '=', 'pa.persona_id')
            ->where('pa.id', $s->paciente_id)->first(['pa.codigo_expediente', 'pe.nombres', 'pe.apellidos']) : null;
        // fecha de la cita de la orden, para saber a quién y por qué se cobra (QA F-01)
        $cita = DB::table('orden_detalles as d')->join('citas as c', 'c.id', '=', 'd.cita_id')
            ->where('d.orden_id', $id)->orderBy('c.inicio')->first(['c.inicio', 'c.codigo_reserva']);

        return self::saldo($s) + [
            'pacienteId' => $s->paciente_id,
            'pacienteNombre' => $pac ? trim($pac->nombres.' '.$pac->apellidos) : null,
            'pacienteCodigo' => $pac?->codigo_expediente,
            'citaInicio' => $cita ? Tiempo::iso($cita->inicio) : null,
            'codigoReserva' => $cita?->codigo_reserva,
            'creadaAt' => Tiempo::iso(DB::table('ordenes')->where('id', $id)->value('created_at')),
            'detalles' => DB::table('orden_detalles')->where('orden_id', $id)->orderBy('id')->get()->map(fn ($d) => [
                'id' => $d->id, 'concepto' => $d->concepto, 'citaId' => $d->cita_id, 'descripcion' => $d->descripcion,
                'cantidad' => (int) $d->cantidad, 'precioUnitario' => round((float) $d->precio_unitario, 2),
            ])->all(),
            'pagos' => DB::table('pagos')->where('orden_id', $id)->orderBy('id')->get()->map(fn ($p) => [
                'id' => $p->id, 'metodo' => $p->metodo, 'monto' => round((float) $p->monto, 2), 'estado' => $p->estado,
                'referencia' => $p->referencia, 'pagadoAt' => Tiempo::iso($p->pagado_at),
            ])->all(),
        ];
    }

    public static function paciente(int $id, bool $conClinico = false): array
    {
        $p = DB::table('pacientes as pa')->join('personas as pe', 'pe.id', '=', 'pa.persona_id')
            ->where('pa.id', $id)->select('pa.*', 'pe.nombres', 'pe.apellidos', 'pe.fecha_nacimiento', 'pe.sexo',
                'pe.tipo_documento', 'pe.numero_documento')->first();

        $out = [
            'id' => $p->id,
            'personaId' => $p->persona_id,
            'codigoExpediente' => $p->codigo_expediente,
            'nombres' => $p->nombres,
            'apellidos' => $p->apellidos,
            'fechaNacimiento' => $p->fecha_nacimiento,
            'sexo' => $p->sexo,
            'tipoDocumento' => $p->tipo_documento,
            'numeroDocumento' => $p->numero_documento,
            'origen' => $p->origen,
            'activo' => (bool) $p->activo,
            'contactos' => DB::table('persona_contactos')->where('persona_id', $p->persona_id)->get()
                ->map(fn ($c) => ['tipo' => $c->tipo, 'valor' => $c->valor, 'esWhatsapp' => (bool) $c->es_whatsapp, 'esPrincipal' => (bool) $c->es_principal])->all(),
            'noShows90d' => self::noShows($id),
        ];
        $out['alertaInasistencia'] = $out['noShows90d'] >= Parametros::int('no_show_limite', 3);

        if ($conClinico) {
            $out['medicoReferente'] = $p->medico_referente;
            $out['diagnosticoReferencia'] = $p->diagnostico_referencia;
            $out['observaciones'] = $p->observaciones;
            $out['condiciones'] = DB::table('paciente_condiciones')->where('paciente_id', $id)->where('activo', true)->orderBy('tipo')->get()
                ->map(fn ($c) => ['id' => $c->id, 'tipo' => $c->tipo, 'descripcion' => $c->descripcion, 'fecha' => $c->fecha])->all();
            $out['contactosEmergencia'] = DB::table('contactos_emergencia')->where('paciente_id', $id)->get()
                ->map(fn ($c) => ['nombre' => $c->nombre, 'parentesco' => $c->parentesco, 'telefono' => $c->telefono])->all();
        }

        return $out;
    }

    /** No-shows en la ventana configurada (RN-08). Se calcula con el "ahora" de la app, no el del motor. */
    public static function noShows(int $pacienteId): int
    {
        $desde = Tiempo::ahora()->subDays(Parametros::int('no_show_ventana_dias', 90));

        return DB::table('citas')->where('paciente_id', $pacienteId)->where('estado', 'NO_ASISTIO')
            ->where('inicio', '>=', Tiempo::db($desde))->count();
    }
}
