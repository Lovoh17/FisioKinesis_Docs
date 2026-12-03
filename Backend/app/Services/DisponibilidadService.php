<?php

namespace App\Services;

use App\Exceptions\ApiException;
use App\Support\Parametros;
use App\Support\Tiempo;
use Carbon\CarbonImmutable;
use Illuminate\Database\Query\Builder;
use Illuminate\Support\Collection;
use Illuminate\Support\Facades\DB;

/**
 * Motor de disponibilidad (RN-01, RN-02, RN-04, RN-05, RN-17, RN-19, RN-20).
 * Todas las fechas de entrada/salida son UTC; los horarios laborales se comparan en hora local.
 */
class DisponibilidadService
{
    public const ESTADOS_ACTIVOS = ['PENDIENTE_PAGO', 'PROGRAMADA', 'CONFIRMADA', 'EN_CURSO'];

    public const PASO_MIN = 15;

    /** Citas que ocupan agenda (las retenciones de pago vencidas ya no cuentan). */
    public function citasActivas(): Builder
    {
        $ahora = Tiempo::db(Tiempo::ahora());

        return DB::table('citas')
            ->whereIn('estado', self::ESTADOS_ACTIVOS)
            ->where(fn ($q) => $q->where('estado', '<>', 'PENDIENTE_PAGO')->orWhere('reserva_expira_en', '>', $ahora));
    }

    public function bufferDe(string $modalidad): int
    {
        return (int) DB::table('modalidades')->where('codigo', $modalidad)->value('buffer_min');
    }

    /**
     * Valida que una cita se pueda guardar. Lanza ApiException si no.
     *
     * @param  array{paciente_id:int, fisioterapeuta_id:int, servicio_id:int, modalidad:string,
     *               consultorio_id:?int, inicio:CarbonImmutable, fin:CarbonImmutable,
     *               buffer_antes_min:int, buffer_despues_min:int}  $c
     */
    public function validar(array $c, ?int $excluirCitaId = null): void
    {
        $existeModalidad = DB::table('servicio_modalidad')
            ->where(['servicio_id' => $c['servicio_id'], 'modalidad' => $c['modalidad']])->exists();
        if (! $existeModalidad) {
            throw ApiException::regla('MODALIDAD_NO_DISPONIBLE', 'El servicio no se ofrece en esa modalidad.');
        }

        $fisio = DB::table('fisioterapeutas')->where('id', $c['fisioterapeuta_id'])->first();
        if (! $fisio || ! $fisio->activo) {
            throw ApiException::regla('FISIO_NO_DISPONIBLE', 'El fisioterapeuta no está activo.');
        }
        $ofrece = DB::table('fisioterapeuta_servicio')
            ->where(['fisioterapeuta_id' => $fisio->id, 'servicio_id' => $c['servicio_id']])->exists();
        if (! $ofrece) {
            throw ApiException::regla('FISIO_NO_OFRECE_SERVICIO', 'El fisioterapeuta no ofrece este servicio.');
        }
        if ($c['modalidad'] !== 'CLINICA' && ! $fisio->atiende_domicilio) {
            throw ApiException::regla('FISIO_NO_DOMICILIO', 'El fisioterapeuta no atiende a domicilio ni en hospital.');
        }

        $bIni = $c['inicio']->subMinutes($c['buffer_antes_min']);
        $bFin = $c['fin']->addMinutes($c['buffer_despues_min']);
        $locIni = Tiempo::local($bIni);
        $locFin = Tiempo::local($bFin);

        if ($this->esFeriado($locIni->toDateString())) {
            throw ApiException::regla('FERIADO', 'La clínica está cerrada ese día (feriado).');
        }
        if (! $this->dentroDeHorario($fisio->id, $locIni, $locFin)) {
            throw ApiException::regla('FUERA_DE_HORARIO',
                'El horario cae fuera de la jornada del fisioterapeuta o cruza un descanso.');
        }

        $ausente = DB::table('fisioterapeuta_ausencias')
            ->where('fisioterapeuta_id', $fisio->id)->where('estado', 'APROBADA')
            ->where('inicio', '<', Tiempo::db($bFin))->where('fin', '>', Tiempo::db($bIni))->exists();
        if ($ausente) {
            throw ApiException::regla('FISIO_AUSENTE', 'El fisioterapeuta tiene una ausencia registrada en ese horario.');
        }

        $choqueFisio = $this->citasActivas()->where('fisioterapeuta_id', $fisio->id)
            ->when($excluirCitaId, fn ($q) => $q->where('id', '<>', $excluirCitaId))
            ->where('bloqueo_inicio', '<', Tiempo::db($bFin))->where('bloqueo_fin', '>', Tiempo::db($bIni))
            ->value('id');
        if ($choqueFisio) {
            throw ApiException::conflicto('CITA_TRASLAPE', 'El fisioterapeuta ya tiene una cita en ese horario.',
                ['recurso' => 'FISIOTERAPEUTA', 'citaId' => $choqueFisio]);
        }

        if (! empty($c['consultorio_id'])) {
            $this->validarConsultorio((int) $c['consultorio_id'], $c['inicio'], $c['fin'], $excluirCitaId);
        }

        $choquePaciente = $this->citasActivas()->where('paciente_id', $c['paciente_id'])
            ->when($excluirCitaId, fn ($q) => $q->where('id', '<>', $excluirCitaId))
            ->where('inicio', '<', Tiempo::db($c['fin']))->where('fin', '>', Tiempo::db($c['inicio']))
            ->value('id');
        if ($choquePaciente) {
            throw ApiException::conflicto('CITA_TRASLAPE', 'El paciente ya tiene otra cita en ese horario.',
                ['recurso' => 'PACIENTE', 'citaId' => $choquePaciente]);
        }
    }

    public function validarConsultorio(int $consultorioId, CarbonImmutable $ini, CarbonImmutable $fin, ?int $excluir = null): void
    {
        $bloqueado = DB::table('consultorio_bloqueos')->where('consultorio_id', $consultorioId)
            ->where('inicio', '<', Tiempo::db($fin))->where('fin', '>', Tiempo::db($ini))->exists();
        if ($bloqueado) {
            throw ApiException::regla('CONSULTORIO_BLOQUEADO', 'El consultorio está bloqueado en ese horario.');
        }
        $choque = $this->citasActivas()->where('consultorio_id', $consultorioId)
            ->when($excluir, fn ($q) => $q->where('id', '<>', $excluir))
            ->where('inicio', '<', Tiempo::db($fin))->where('fin', '>', Tiempo::db($ini))->value('id');
        if ($choque) {
            throw ApiException::conflicto('CITA_TRASLAPE', 'El consultorio ya está ocupado en ese horario.',
                ['recurso' => 'CONSULTORIO', 'citaId' => $choque]);
        }
    }

    /** Primer consultorio activo libre en el intervalo, o null. */
    public function consultorioLibre(CarbonImmutable $ini, CarbonImmutable $fin, ?int $excluir = null): ?int
    {
        foreach (DB::table('consultorios')->where('activo', true)->orderBy('id')->pluck('id') as $id) {
            try {
                $this->validarConsultorio($id, $ini, $fin, $excluir);

                return $id;
            } catch (ApiException) {
                // probar el siguiente
            }
        }

        return null;
    }

    public function esFeriado(string $fechaLocal): bool
    {
        return DB::table('feriados')->where('fecha', $fechaLocal)->where('cierra_clinica', true)->exists();
    }

    /** Bloques laborales vigentes de un fisio para una fecha local, con sus descansos (horas H:i:s). */
    public function bloquesDelDia(int $fisioId, string $fechaLocal): Collection
    {
        $dia = CarbonImmutable::parse($fechaLocal)->dayOfWeekIso;

        $bloques = DB::table('horarios_laborales')
            ->where('fisioterapeuta_id', $fisioId)->where('dia_semana', $dia)
            ->where('vigente_desde', '<=', $fechaLocal)
            ->where(fn ($q) => $q->whereNull('vigente_hasta')->orWhere('vigente_hasta', '>=', $fechaLocal))
            ->orderBy('hora_inicio')->get();

        $descansos = DB::table('descansos')->whereIn('horario_laboral_id', $bloques->pluck('id'))->get()->groupBy('horario_laboral_id');

        return $bloques->map(fn ($b) => (object) [
            'id' => $b->id,
            'inicio' => Tiempo::hora($b->hora_inicio),
            'fin' => Tiempo::hora($b->hora_fin),
            'descansos' => ($descansos[$b->id] ?? collect())->map(fn ($d) => (object) [
                'inicio' => Tiempo::hora($d->hora_inicio), 'fin' => Tiempo::hora($d->hora_fin), 'descripcion' => $d->descripcion,
            ])->values(),
        ]);
    }

    /** ¿El intervalo local [ini, fin) cae dentro de un bloque y fuera de sus descansos? */
    public function dentroDeHorario(int $fisioId, CarbonImmutable $locIni, CarbonImmutable $locFin): bool
    {
        if ($locIni->toDateString() !== $locFin->subSecond()->toDateString()) {
            return false;   // cruza la medianoche
        }
        $hIni = $locIni->format('H:i:s');
        $hFin = $locFin->toDateString() === $locIni->toDateString() ? $locFin->format('H:i:s') : '24:00:00';

        foreach ($this->bloquesDelDia($fisioId, $locIni->toDateString()) as $b) {
            if ($b->inicio <= $hIni && $b->fin >= $hFin) {
                $cruza = $b->descansos->contains(fn ($d) => $d->inicio < $hFin && $d->fin > $hIni);
                if (! $cruza) {
                    return true;
                }
            }
        }

        return false;
    }

    /**
     * Horarios libres (RF-15, RF-42). Sin $fisioId = "cualquier fisioterapeuta":
     * un resultado por hora, asignado al fisio con menos citas ese día (RN-16).
     */
    public function horariosLibres(int $servicioId, string $modalidad, ?int $fisioId, string $desdeLocal, int $dias, bool $portal): array
    {
        $servicio = DB::table('servicios')->where('id', $servicioId)->where('activo', true)->first();
        if (! $servicio || ($portal && ! $servicio->reservable_online)) {
            throw ApiException::regla('SERVICIO_NO_DISPONIBLE', 'El servicio no está disponible para reservar.');
        }
        if (! DB::table('servicio_modalidad')->where(['servicio_id' => $servicioId, 'modalidad' => $modalidad])->exists()) {
            throw ApiException::regla('MODALIDAD_NO_DISPONIBLE', 'El servicio no se ofrece en esa modalidad.');
        }

        $dur = (int) $servicio->duracion_min;
        $buf = $this->bufferDe($modalidad);

        $fisios = DB::table('fisioterapeutas as f')
            ->join('fisioterapeuta_servicio as fs', 'fs.fisioterapeuta_id', '=', 'f.id')
            ->where('fs.servicio_id', $servicioId)->where('f.activo', true)
            ->when($portal, fn ($q) => $q->where('f.acepta_reserva_online', true))
            ->when($modalidad !== 'CLINICA', fn ($q) => $q->where('f.atiende_domicilio', true))
            ->when($fisioId, fn ($q) => $q->where('f.id', $fisioId))
            ->orderBy('f.id')->pluck('f.id');

        $minInicio = Tiempo::ahora()->addHours($portal ? Parametros::int('reserva_anticipacion_min_h', 2) : 0);
        $maxFecha = $portal ? Tiempo::local(Tiempo::ahora())->addDays(Parametros::int('reserva_anticipacion_max_d', 60))->toDateString() : null;
        $consultorios = DB::table('consultorios')->where('activo', true)->orderBy('id')->pluck('id');

        $resultado = [];
        $fecha = CarbonImmutable::parse($desdeLocal, Tiempo::ZONA)->startOfDay();

        for ($d = 0; $d < $dias; $d++, $fecha = $fecha->addDay()) {
            $f = $fecha->toDateString();
            if (($maxFecha && $f > $maxFecha) || $this->esFeriado($f)) {
                continue;
            }
            [$diaIni, $diaFin] = Tiempo::rangoDia($f);
            $ocupadas = $this->citasActivas()
                ->where('bloqueo_fin', '>', Tiempo::db($diaIni->subHours(2)))->where('bloqueo_inicio', '<', Tiempo::db($diaFin->addHours(2)))
                ->get(['fisioterapeuta_id', 'consultorio_id', 'inicio', 'fin', 'bloqueo_inicio', 'bloqueo_fin']);
            $ausencias = DB::table('fisioterapeuta_ausencias')->where('estado', 'APROBADA')
                ->where('fin', '>', Tiempo::db($diaIni))->where('inicio', '<', Tiempo::db($diaFin))->get();
            $bloqueosCons = DB::table('consultorio_bloqueos')
                ->where('fin', '>', Tiempo::db($diaIni))->where('inicio', '<', Tiempo::db($diaFin))->get();
            $carga = $ocupadas->where('inicio', '>=', Tiempo::db($diaIni))->countBy('fisioterapeuta_id');

            foreach ($fisios as $fid) {
                foreach ($this->bloquesDelDia($fid, $f) as $b) {
                    $bloqueIni = CarbonImmutable::parse("{$f} {$b->inicio}", Tiempo::ZONA);
                    $bloqueFin = CarbonImmutable::parse("{$f} {$b->fin}", Tiempo::ZONA);

                    for ($ini = $bloqueIni->addMinutes($buf); $ini->addMinutes($dur + $buf) <= $bloqueFin; $ini = $ini->addMinutes(self::PASO_MIN)) {
                        $fin = $ini->addMinutes($dur);
                        $hIni = $ini->subMinutes($buf)->format('H:i:s');
                        $hFin = $fin->addMinutes($buf)->format('H:i:s');
                        if ($b->descansos->contains(fn ($x) => $x->inicio < $hFin && $x->fin > $hIni)) {
                            continue;
                        }
                        $iniU = $ini->utc();
                        $finU = $fin->utc();
                        if ($iniU < $minInicio) {
                            continue;
                        }
                        $bI = Tiempo::db($iniU->subMinutes($buf));
                        $bF = Tiempo::db($finU->addMinutes($buf));
                        if ($ocupadas->contains(fn ($c) => $c->fisioterapeuta_id == $fid && $c->bloqueo_inicio < $bF && $c->bloqueo_fin > $bI)) {
                            continue;
                        }
                        if ($ausencias->contains(fn ($a) => $a->fisioterapeuta_id == $fid && $a->inicio < $bF && $a->fin > $bI)) {
                            continue;
                        }
                        $consultorio = null;
                        if ($modalidad === 'CLINICA') {
                            $i = Tiempo::db($iniU);
                            $e = Tiempo::db($finU);
                            $consultorio = $consultorios->first(fn ($cid) => ! $ocupadas->contains(fn ($c) => $c->consultorio_id == $cid && $c->inicio < $e && $c->fin > $i)
                                && ! $bloqueosCons->contains(fn ($x) => $x->consultorio_id == $cid && $x->inicio < $e && $x->fin > $i));
                            if (! $consultorio) {
                                continue;
                            }
                        }
                        $resultado[] = [
                            'fisioterapeutaId' => $fid,
                            'inicio' => $iniU->format('Y-m-d\TH:i:s\Z'),
                            'fin' => $finU->format('Y-m-d\TH:i:s\Z'),
                            'consultorioId' => $consultorio,
                            '_carga' => $carga[$fid] ?? 0,
                        ];
                    }
                }
            }
        }

        if (! $fisioId) {   // "cualquiera": un horario por hora, al fisio con menos carga
            $resultado = collect($resultado)->groupBy('inicio')
                ->map(fn ($g) => $g->sortBy([['_carga', 'asc'], ['fisioterapeutaId', 'asc']])->first())
                ->values()->all();
        }

        usort($resultado, fn ($a, $b) => [$a['inicio'], $a['fisioterapeutaId']] <=> [$b['inicio'], $b['fisioterapeutaId']]);

        return array_map(fn ($s) => array_diff_key($s, ['_carga' => 1]), $resultado);
    }

    /**
     * RN-16: fisio con menos citas ese día, que ofrece el servicio y está libre en el intervalo.
     */
    public function asignarFisio(array $c, bool $portal): int
    {
        [$diaIni, $diaFin] = Tiempo::rangoDia(Tiempo::local($c['inicio'])->toDateString());

        $candidatos = DB::table('fisioterapeutas as f')
            ->join('fisioterapeuta_servicio as fs', 'fs.fisioterapeuta_id', '=', 'f.id')
            ->where('fs.servicio_id', $c['servicio_id'])->where('f.activo', true)
            ->when($portal, fn ($q) => $q->where('f.acepta_reserva_online', true))
            ->when($c['modalidad'] !== 'CLINICA', fn ($q) => $q->where('f.atiende_domicilio', true))
            ->pluck('f.id');

        $carga = $this->citasActivas()->whereIn('fisioterapeuta_id', $candidatos)
            ->where('inicio', '>=', Tiempo::db($diaIni))->where('inicio', '<', Tiempo::db($diaFin))
            ->selectRaw('fisioterapeuta_id, count(*) as n')->groupBy('fisioterapeuta_id')->pluck('n', 'fisioterapeuta_id');

        $ordenados = $candidatos->sortBy(fn ($id) => [(int) ($carga[$id] ?? 0), $id])->values();

        foreach ($ordenados as $id) {
            try {
                $this->validar(array_merge($c, ['fisioterapeuta_id' => $id, 'consultorio_id' => null]));

                return $id;
            } catch (ApiException $e) {
                if ($e->codigo === 'CITA_TRASLAPE' && ($e->detalles['recurso'] ?? null) === 'PACIENTE') {
                    throw $e;
                }
            }
        }

        throw ApiException::conflicto('SIN_DISPONIBILIDAD', 'No hay fisioterapeutas libres en ese horario.');
    }
}
