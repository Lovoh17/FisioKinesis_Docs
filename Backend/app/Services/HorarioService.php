<?php

namespace App\Services;

use App\Exceptions\ApiException;
use App\Support\Tiempo;
use Carbon\CarbonImmutable;
use Illuminate\Support\Facades\DB;

/** M05 · Horarios laborales con descansos y vigencias (RF-10, RF-53, RN-19, RN-20). */
class HorarioService
{
    public function __construct(private DisponibilidadService $disp) {}

    /**
     * Reemplaza el horario semanal a partir de $vigenteDesde.
     * Devuelve las citas futuras que dejan de caber en el nuevo horario.
     *
     * @param  array<int, array{diaSemana:int, horaInicio:string, horaFin:string, descansos?:array}>  $bloques
     */
    public function reemplazar(int $fisioId, string $vigenteDesde, array $bloques): array
    {
        $this->validarBloques($bloques);

        DB::transaction(function () use ($fisioId, $vigenteDesde, $bloques) {
            // Versiones que empiezan en o después de la nueva fecha se descartan
            DB::table('horarios_laborales')->where('fisioterapeuta_id', $fisioId)
                ->where('vigente_desde', '>=', $vigenteDesde)->delete();

            // La versión vigente se cierra el día anterior (no se edita el pasado)
            DB::table('horarios_laborales')->where('fisioterapeuta_id', $fisioId)
                ->where(fn ($q) => $q->whereNull('vigente_hasta')->orWhere('vigente_hasta', '>=', $vigenteDesde))
                ->update(['vigente_hasta' => CarbonImmutable::parse($vigenteDesde)->subDay()->toDateString()]);

            foreach ($bloques as $b) {
                $id = DB::table('horarios_laborales')->insertGetId([
                    'fisioterapeuta_id' => $fisioId,
                    'dia_semana' => $b['diaSemana'],
                    'hora_inicio' => Tiempo::hora($b['horaInicio']),
                    'hora_fin' => Tiempo::hora($b['horaFin']),
                    'vigente_desde' => $vigenteDesde,
                ]);
                foreach ($b['descansos'] ?? [] as $d) {
                    DB::table('descansos')->insert([
                        'horario_laboral_id' => $id,
                        'hora_inicio' => Tiempo::hora($d['horaInicio']),
                        'hora_fin' => Tiempo::hora($d['horaFin']),
                        'descripcion' => $d['descripcion'] ?? 'Almuerzo',
                    ]);
                }
            }
        });

        return $this->citasAfectadas($fisioId, $vigenteDesde);
    }

    private function validarBloques(array $bloques): void
    {
        $clinica = DB::table('horarios_clinica')->get()->keyBy('dia_semana');
        $porDia = [];

        foreach ($bloques as $i => $b) {
            $ini = Tiempo::hora($b['horaInicio']);
            $fin = Tiempo::hora($b['horaFin']);
            $dia = (int) $b['diaSemana'];

            if ($fin <= $ini) {
                throw ApiException::regla('HORARIO_INVALIDO', "Bloque {$i}: la hora de fin debe ser mayor que la de inicio.");
            }
            $c = $clinica[$dia] ?? null;
            if (! $c) {
                throw ApiException::regla('CLINICA_CERRADA', "Bloque {$i}: la clínica no abre ese día.");
            }
            if ($ini < Tiempo::hora($c->abre) || $fin > Tiempo::hora($c->cierra)) {
                throw ApiException::regla('FUERA_HORARIO_CLINICA',
                    "Bloque {$i}: debe estar dentro del horario de la clínica ({$c->abre}–{$c->cierra}).");
            }
            foreach ($porDia[$dia] ?? [] as [$oIni, $oFin]) {
                if ($ini < $oFin && $fin > $oIni) {
                    throw ApiException::regla('BLOQUES_TRASLAPADOS', "Bloque {$i}: se traslapa con otro bloque del mismo día.");
                }
            }
            $porDia[$dia][] = [$ini, $fin];

            $desc = [];
            foreach ($b['descansos'] ?? [] as $j => $d) {
                $dIni = Tiempo::hora($d['horaInicio']);
                $dFin = Tiempo::hora($d['horaFin']);
                if ($dFin <= $dIni || $dIni <= $ini || $dFin >= $fin) {
                    throw ApiException::regla('DESCANSO_INVALIDO',
                        "Bloque {$i}, descanso {$j}: debe quedar dentro del bloque ({$ini}–{$fin}).");
                }
                foreach ($desc as [$xIni, $xFin]) {
                    if ($dIni < $xFin && $dFin > $xIni) {
                        throw ApiException::regla('DESCANSO_INVALIDO', "Bloque {$i}: los descansos se traslapan.");
                    }
                }
                $desc[] = [$dIni, $dFin];
            }
        }
    }

    /** Citas activas desde la fecha que ya no caben en el horario (para reprogramarlas). */
    public function citasAfectadas(int $fisioId, string $desdeLocal): array
    {
        [$ini] = Tiempo::rangoDia($desdeLocal);

        return $this->disp->citasActivas()->where('fisioterapeuta_id', $fisioId)
            ->where('inicio', '>=', Tiempo::db($ini))->orderBy('inicio')->get()
            ->filter(fn ($c) => ! $this->disp->dentroDeHorario(
                $fisioId,
                Tiempo::local(CarbonImmutable::parse($c->bloqueo_inicio, 'UTC')),
                Tiempo::local(CarbonImmutable::parse($c->bloqueo_fin, 'UTC')),
            ))
            ->map(fn ($c) => ['id' => $c->id, 'codigoReserva' => $c->codigo_reserva, 'inicio' => Tiempo::iso($c->inicio)])
            ->values()->all();
    }

    /** Horario vigente en una fecha, agrupado para la UI. */
    public function vigente(int $fisioId, string $fechaLocal): array
    {
        $out = [];
        for ($dia = 1; $dia <= 7; $dia++) {
            $fecha = CarbonImmutable::parse($fechaLocal)->startOfWeek()->addDays($dia - 1);
            // se usa la vigencia en la fecha consultada, no en la del día de la semana
            $bloques = DB::table('horarios_laborales')->where('fisioterapeuta_id', $fisioId)->where('dia_semana', $dia)
                ->where('vigente_desde', '<=', $fechaLocal)
                ->where(fn ($q) => $q->whereNull('vigente_hasta')->orWhere('vigente_hasta', '>=', $fechaLocal))
                ->orderBy('hora_inicio')->get();
            foreach ($bloques as $b) {
                $out[] = [
                    'id' => $b->id,
                    'diaSemana' => $dia,
                    'horaInicio' => Tiempo::hora($b->hora_inicio),
                    'horaFin' => Tiempo::hora($b->hora_fin),
                    'vigenteDesde' => $b->vigente_desde,
                    'vigenteHasta' => $b->vigente_hasta,
                    'descansos' => DB::table('descansos')->where('horario_laboral_id', $b->id)->orderBy('hora_inicio')->get()
                        ->map(fn ($d) => ['horaInicio' => Tiempo::hora($d->hora_inicio), 'horaFin' => Tiempo::hora($d->hora_fin), 'descripcion' => $d->descripcion])
                        ->all(),
                ];
            }
            unset($fecha);
        }

        return $out;
    }
}
