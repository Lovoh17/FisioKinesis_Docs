<?php

namespace App\Support;

use Carbon\CarbonImmutable;
use Illuminate\Support\Facades\DB;

/** Datos legibles de una cita para correos y notificaciones (fechas en hora de Guatemala). */
final class CitaInfo
{
    public static function de(int $citaId): ?array
    {
        $c = DB::table('citas as c')
            ->join('servicios as s', 's.id', '=', 'c.servicio_id')
            ->join('fisioterapeutas as f', 'f.id', '=', 'c.fisioterapeuta_id')
            ->join('personas as pf', 'pf.id', '=', 'f.persona_id')
            ->join('pacientes as pa', 'pa.id', '=', 'c.paciente_id')
            ->join('personas as pp', 'pp.id', '=', 'pa.persona_id')
            ->leftJoin('consultorios as co', 'co.id', '=', 'c.consultorio_id')
            ->leftJoin('direcciones as d', 'd.id', '=', 'c.direccion_id')
            ->leftJoin('centros_hospitalarios as h', 'h.id', '=', 'c.centro_hospitalario_id')
            ->where('c.id', $citaId)
            ->first([
                'c.*', 's.nombre as servicio', 'f.titulo', 'pf.nombres as f_nombres', 'pf.apellidos as f_apellidos',
                'f.persona_id as fisio_persona_id', 'pa.persona_id as paciente_persona_id',
                'pp.nombres as p_nombres', 'pp.apellidos as p_apellidos',
                'co.codigo as consultorio', 'd.linea1 as direccion', 'h.nombre as hospital',
            ]);
        if (! $c) {
            return null;
        }

        $ini = Tiempo::local(CarbonImmutable::parse($c->inicio, 'UTC'))->locale('es');
        $fin = Tiempo::local(CarbonImmutable::parse($c->fin, 'UTC'))->locale('es');
        $lugar = match ($c->modalidad) {
            'CLINICA' => "Clínica {$c->consultorio} · 7a. Av. 9-64 zona 9, Edificio Zona Médica, Torre 1, 3er nivel",
            'DOMICILIO' => "A domicilio · {$c->direccion}",
            default => "Hospital · {$c->hospital}".($c->habitacion ? ", habitación {$c->habitacion}" : ''),
        };
        $orden = DB::table('orden_detalles as od')->join('v_orden_saldo as s', 's.orden_id', '=', 'od.orden_id')
            ->where('od.cita_id', $citaId)->first(['s.*']);

        return [
            'id' => (int) $c->id,
            'codigo' => $c->codigo_reserva,
            'estado' => $c->estado,
            'servicio' => $c->servicio,
            'fisio' => "{$c->titulo} {$c->f_nombres} {$c->f_apellidos}",
            'paciente' => "{$c->p_nombres} {$c->p_apellidos}",
            'pacienteNombre' => $c->p_nombres,
            'pacienteId' => (int) $c->paciente_id,
            'fisioId' => (int) $c->fisioterapeuta_id,
            'fisioPersonaId' => (int) $c->fisio_persona_id,
            'pacientePersonaId' => (int) $c->paciente_persona_id,
            'canal' => $c->canal_reserva,
            'inicioUtc' => CarbonImmutable::parse($c->inicio, 'UTC'),
            'fecha' => ucfirst($ini->translatedFormat('l j \d\e F \d\e Y')),
            'hora' => $ini->format('H:i').' – '.$fin->format('H:i'),
            'lugar' => $lugar,
            'saldo' => $orden ? round((float) $orden->saldo, 2) : null,
            'total' => $orden ? round((float) $orden->total, 2) : null,
            'ordenId' => $orden?->orden_id,
        ];
    }

    /** Correo de contacto del paciente: el de su cuenta del portal o el contacto principal. */
    public static function correoPaciente(int $pacientePersonaId): ?string
    {
        return DB::table('usuarios')->where('persona_id', $pacientePersonaId)->where('activo', true)->value('email')
            ?? DB::table('persona_contactos')->where(['persona_id' => $pacientePersonaId, 'tipo' => 'EMAIL'])
                ->orderByDesc('es_principal')->value('valor');
    }

    public static function quetzales(?float $monto): string
    {
        return 'Q '.number_format((float) $monto, 2);
    }
}
