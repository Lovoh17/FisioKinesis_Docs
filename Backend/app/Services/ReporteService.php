<?php

namespace App\Services;

use App\Exceptions\ApiException;
use App\Support\Tiempo;
use Carbon\CarbonImmutable;
use Illuminate\Support\Facades\DB;

/**
 * M11 · Reportes por rango de fechas (RF-32 a RF-35).
 * Todos devuelven la misma forma, para pintarlos en la app y exportarlos a CSV/PDF:
 *   { titulo, desde, hasta, resumen: [{etiqueta, valor}], tablas: [{titulo, columnas, filas}] }
 */
class ReporteService
{
    private const OCUPAN = ['PENDIENTE_PAGO', 'PROGRAMADA', 'CONFIRMADA', 'EN_CURSO', 'COMPLETADA'];

    public function __construct(private DisponibilidadService $disp) {}

    public function generar(string $tipo, string $desde, string $hasta): array
    {
        if ($desde > $hasta) {
            throw ApiException::regla('RANGO_INVALIDO', 'La fecha inicial debe ser anterior a la final.');
        }
        if (CarbonImmutable::parse($desde)->diffInDays(CarbonImmutable::parse($hasta)) > 366) {
            throw ApiException::regla('RANGO_INVALIDO', 'El rango máximo es de un año.');
        }

        return match ($tipo) {
            'ocupacion' => $this->ocupacion($desde, $hasta),
            'inasistencias' => $this->inasistencias($desde, $hasta),
            'ingresos' => $this->ingresos($desde, $hasta),
            default => throw ApiException::regla('REPORTE_INVALIDO', 'Reporte no reconocido.'),
        };
    }

    /** RF-32 · Ocupación por fisioterapeuta y por consultorio. */
    private function ocupacion(string $desde, string $hasta): array
    {
        [$ini] = Tiempo::rangoDia($desde);
        [, $fin] = Tiempo::rangoDia($hasta);
        $citas = DB::table('citas')->whereIn('estado', self::OCUPAN)
            ->where('inicio', '>=', Tiempo::db($ini))->where('inicio', '<', Tiempo::db($fin))->get(['fisioterapeuta_id', 'consultorio_id', 'inicio', 'fin']);
        $min = fn ($c) => (strtotime($c->fin.' UTC') - strtotime($c->inicio.' UTC')) / 60;
        $hm = fn (string $a, string $b) => (strtotime("1970-01-01 {$b} UTC") - strtotime("1970-01-01 {$a} UTC")) / 60;

        $fisios = DB::table('fisioterapeutas as f')->join('personas as p', 'p.id', '=', 'f.persona_id')
            ->where('f.activo', true)->orderBy('f.id')->get(['f.id', 'f.titulo', 'p.nombres', 'p.apellidos']);
        $filasFisio = [];
        $totDisp = 0;
        $totRes = 0;
        foreach ($fisios as $f) {
            $disp = 0;
            for ($d = CarbonImmutable::parse($desde); $d->toDateString() <= $hasta; $d = $d->addDay()) {
                if ($this->disp->esFeriado($d->toDateString())) {
                    continue;
                }
                foreach ($this->disp->bloquesDelDia($f->id, $d->toDateString()) as $b) {
                    $disp += $hm($b->inicio, $b->fin) - $b->descansos->sum(fn ($x) => $hm($x->inicio, $x->fin));
                }
            }
            $res = $citas->where('fisioterapeuta_id', $f->id)->sum($min);
            $n = $citas->where('fisioterapeuta_id', $f->id)->count();
            $totDisp += $disp;
            $totRes += $res;
            $filasFisio[] = ["{$f->titulo} {$f->nombres} {$f->apellidos}", $n, round($disp / 60, 2), round($res / 60, 2), $this->pct($res, $disp)];
        }

        $clinica = DB::table('horarios_clinica')->get()->keyBy('dia_semana');
        $filasCons = [];
        foreach (DB::table('consultorios')->where('activo', true)->orderBy('id')->get() as $co) {
            $disp = 0;
            for ($d = CarbonImmutable::parse($desde); $d->toDateString() <= $hasta; $d = $d->addDay()) {
                $h = $clinica[$d->dayOfWeekIso] ?? null;
                if ($h && ! $this->disp->esFeriado($d->toDateString())) {
                    $disp += $hm(Tiempo::hora($h->abre), Tiempo::hora($h->cierra));
                }
            }
            $res = $citas->where('consultorio_id', $co->id)->sum($min);
            $filasCons[] = ["Clínica {$co->codigo}", $citas->where('consultorio_id', $co->id)->count(), round($disp / 60, 2), round($res / 60, 2), $this->pct($res, $disp)];
        }

        return [
            'titulo' => 'Ocupación de la agenda',
            'desde' => $desde,
            'hasta' => $hasta,
            'resumen' => [
                ['etiqueta' => 'Ocupación general', 'valor' => $this->pct($totRes, $totDisp).' %'],
                ['etiqueta' => 'Horas reservadas', 'valor' => number_format($totRes / 60, 2).' h'],
                ['etiqueta' => 'Horas disponibles', 'valor' => number_format($totDisp / 60, 2).' h'],
                ['etiqueta' => 'Citas', 'valor' => (string) $citas->count()],
            ],
            'tablas' => [
                ['titulo' => 'Por fisioterapeuta', 'columnas' => ['Fisioterapeuta', 'Citas', 'Horas disponibles', 'Horas reservadas', 'Ocupación %'], 'formatos' => ['texto', 'entero', 'horas', 'horas', 'pct'], 'filas' => $filasFisio],
                ['titulo' => 'Por consultorio', 'columnas' => ['Consultorio', 'Citas', 'Horas de apertura', 'Horas ocupadas', 'Ocupación %'], 'formatos' => ['texto', 'entero', 'horas', 'horas', 'pct'], 'filas' => $filasCons],
            ],
        ];
    }

    /** RF-33 · Inasistencias y cancelaciones, con motivos. */
    private function inasistencias(string $desde, string $hasta): array
    {
        [$ini] = Tiempo::rangoDia($desde);
        [, $fin] = Tiempo::rangoDia($hasta);
        $base = DB::table('citas as c')->where('c.inicio', '>=', Tiempo::db($ini))->where('c.inicio', '<', Tiempo::db($fin))
            ->whereNotIn('c.estado', ['EXPIRADA', 'REPROGRAMADA']);

        $porEstado = (clone $base)->selectRaw('c.estado, count(*) as n')->groupBy('c.estado')->pluck('n', 'estado');
        $completadas = (int) ($porEstado['COMPLETADA'] ?? 0);
        $noShows = (int) ($porEstado['NO_ASISTIO'] ?? 0);
        $canceladas = (int) ($porEstado['CANCELADA'] ?? 0);
        $tardias = (clone $base)->join('cita_cancelaciones as cc', 'cc.cita_id', '=', 'c.id')->where('cc.es_tardia', true)->count();

        $porFisio = (clone $base)->join('fisioterapeutas as f', 'f.id', '=', 'c.fisioterapeuta_id')->join('personas as p', 'p.id', '=', 'f.persona_id')
            ->selectRaw("f.titulo, p.nombres, p.apellidos,
                sum(case when c.estado = 'COMPLETADA' then 1 else 0 end) as completadas,
                sum(case when c.estado = 'NO_ASISTIO' then 1 else 0 end) as no_shows,
                sum(case when c.estado = 'CANCELADA' then 1 else 0 end) as canceladas")
            ->selectRaw('f.id as fid')->groupBy('f.id', 'f.titulo', 'p.nombres', 'p.apellidos')->get()->keyBy('fid');
        $porFisio = DB::table('fisioterapeutas as f')->join('personas as p', 'p.id', '=', 'f.persona_id')
            ->where('f.activo', true)->orWhereIn('f.id', $porFisio->keys())->orderBy('f.id')->get(['f.id', 'f.titulo', 'p.nombres', 'p.apellidos'])
            ->map(function ($f) use ($porFisio) {
                $r = $porFisio[$f->id] ?? null;
                [$c, $ns, $ca] = [(int) ($r->completadas ?? 0), (int) ($r->no_shows ?? 0), (int) ($r->canceladas ?? 0)];

                return ["{$f->titulo} {$f->nombres} {$f->apellidos}", $c, $ns, $ca, $this->pct($ns, $c + $ns)];
            })->all();

        $motivos = (clone $base)->join('cita_cancelaciones as cc', 'cc.cita_id', '=', 'c.id')->join('motivos_cancelacion as m', 'm.id', '=', 'cc.motivo_id')
            ->selectRaw('m.nombre, cc.cancelado_por, count(*) as n')->groupBy('m.nombre', 'cc.cancelado_por')->orderByDesc('n')->get()
            ->map(fn ($r) => [$r->nombre, $r->cancelado_por === 'PACIENTE' ? 'Paciente' : 'Clínica', (int) $r->n])->all();

        $reincidentes = (clone $base)->where('c.estado', 'NO_ASISTIO')->join('pacientes as pa', 'pa.id', '=', 'c.paciente_id')->join('personas as pp', 'pp.id', '=', 'pa.persona_id')
            ->selectRaw('pa.codigo_expediente, pp.nombres, pp.apellidos, count(*) as n')->groupBy('pa.id', 'pa.codigo_expediente', 'pp.nombres', 'pp.apellidos')
            ->orderByDesc('n')->limit(10)->get()->map(fn ($r) => [$r->codigo_expediente, "{$r->nombres} {$r->apellidos}", (int) $r->n])->all();

        return [
            'titulo' => 'Inasistencias y cancelaciones',
            'desde' => $desde,
            'hasta' => $hasta,
            'resumen' => [
                ['etiqueta' => 'Tasa de inasistencia', 'valor' => $this->pct($noShows, $completadas + $noShows).' %'],
                ['etiqueta' => 'No asistieron', 'valor' => (string) $noShows],
                ['etiqueta' => 'Canceladas', 'valor' => (string) $canceladas],
                ['etiqueta' => 'Cancelaciones tardías', 'valor' => (string) $tardias],
                ['etiqueta' => 'Completadas', 'valor' => (string) $completadas],
            ],
            'tablas' => [
                ['titulo' => 'Por fisioterapeuta', 'columnas' => ['Fisioterapeuta', 'Completadas', 'No asistió', 'Canceladas', 'Inasistencia %'], 'formatos' => ['texto', 'entero', 'entero', 'entero', 'pct'], 'filas' => $porFisio],
                ['titulo' => 'Motivos de cancelación', 'columnas' => ['Motivo', 'Canceló', 'Cantidad'], 'formatos' => ['texto', 'texto', 'entero'], 'filas' => $motivos],
                ['titulo' => 'Pacientes con más inasistencias', 'columnas' => ['Expediente', 'Paciente', 'No asistió'], 'formatos' => ['texto', 'texto', 'entero'], 'filas' => $reincidentes],
            ],
        ];
    }

    /** RF-34 · Ingresos por método, servicio y fisioterapeuta (pagos aprobados en el rango). */
    private function ingresos(string $desde, string $hasta): array
    {
        [$ini] = Tiempo::rangoDia($desde);
        [, $fin] = Tiempo::rangoDia($hasta);
        $pagos = DB::table('pagos as pg')->where('pg.estado', 'APROBADO')
            ->where('pg.pagado_at', '>=', Tiempo::db($ini))->where('pg.pagado_at', '<', Tiempo::db($fin));

        $total = round((float) (clone $pagos)->sum('pg.monto'), 2);
        $porMetodo = (clone $pagos)->join('metodos_pago as m', 'm.codigo', '=', 'pg.metodo')
            ->selectRaw('m.nombre, count(*) as n, sum(pg.monto) as total')->groupBy('m.nombre')->orderByDesc('total')->get()
            ->map(fn ($r) => [$r->nombre, (int) $r->n, round((float) $r->total, 2), $this->pct((float) $r->total, $total)])->all();

        // Cada pago se atribuye al servicio y al fisio de la cita de su orden
        $conCita = (clone $pagos)->join('orden_detalles as od', function ($j) {
            $j->on('od.orden_id', '=', 'pg.orden_id')->where('od.concepto', '=', 'SESION');
        })->join('citas as c', 'c.id', '=', 'od.cita_id');

        // recargo de cada orden pagada (se cuenta una vez por orden, no por pago)
        $recargoOrden = DB::table('orden_detalles')->where('concepto', 'RECARGO_ELECCION_FISIO')
            ->whereIn('orden_id', (clone $pagos)->select('pg.orden_id'))
            ->selectRaw('orden_id, sum(precio_unitario * cantidad) as r')->groupBy('orden_id')->pluck('r', 'orden_id');
        $recargoPor = fn (string $col) => (clone $conCita)->distinct()->get(['pg.orden_id', $col.' as k'])
            ->groupBy('k')->map(fn ($g) => round($g->sum(fn ($o) => (float) ($recargoOrden[$o->orden_id] ?? 0)), 2));
        $recServ = $recargoPor('c.servicio_id');
        $porServicio = (clone $conCita)->join('servicios as s', 's.id', '=', 'c.servicio_id')
            ->selectRaw('s.id, s.nombre, count(*) as n, sum(pg.monto) as total')->groupBy('s.id', 's.nombre')->orderByDesc('total')->get()
            ->map(fn ($r) => [$r->nombre, (int) $r->n, round((float) $r->total - ($recServ[$r->id] ?? 0), 2), $recServ[$r->id] ?? 0.0, round((float) $r->total, 2)])->all();

        $porFisio = (clone $conCita)->join('fisioterapeutas as f', 'f.id', '=', 'c.fisioterapeuta_id')->join('personas as p', 'p.id', '=', 'f.persona_id')
            ->selectRaw('f.id, f.titulo, p.nombres, p.apellidos, count(*) as n, sum(pg.monto) as total')
            ->groupBy('f.id', 'f.titulo', 'p.nombres', 'p.apellidos')->orderByDesc('total')->get();
        $recFisio = $recargoPor('c.fisioterapeuta_id');
        $porFisio = $porFisio->map(fn ($r) => ["{$r->titulo} {$r->nombres} {$r->apellidos}", (int) $r->n,
            round((float) $r->total - ($recFisio[$r->id] ?? 0), 2), $recFisio[$r->id] ?? 0.0, round((float) $r->total, 2)])->all();

        $recargos = round((float) DB::table('orden_detalles as od')->where('od.concepto', 'RECARGO_ELECCION_FISIO')
            ->whereIn('od.orden_id', (clone $pagos)->select('pg.orden_id'))->sum('od.precio_unitario'), 2);
        $enLinea = round((float) (clone $pagos)->where('pg.metodo', 'TARJETA_ONLINE')->sum('pg.monto'), 2);

        return [
            'titulo' => 'Ingresos',
            'desde' => $desde,
            'hasta' => $hasta,
            'resumen' => [
                ['etiqueta' => 'Total cobrado', 'valor' => 'Q '.number_format($total, 2)],
                ['etiqueta' => 'Pagos', 'valor' => (string) (clone $pagos)->count()],
                ['etiqueta' => 'En línea (simulado)', 'valor' => 'Q '.number_format($enLinea, 2)],
                ['etiqueta' => 'Recargos por elección de fisio', 'valor' => 'Q '.number_format($recargos, 2)],
            ],
            'tablas' => [
                ['titulo' => 'Por método de pago', 'columnas' => ['Método', 'Pagos', 'Total', '% del total'], 'formatos' => ['texto', 'entero', 'moneda', 'pct'], 'filas' => $porMetodo],
                ['titulo' => 'Por servicio', 'columnas' => ['Servicio', 'Pagos', 'Sesiones', 'Recargos', 'Total'], 'formatos' => ['texto', 'entero', 'moneda', 'moneda', 'moneda'], 'filas' => $porServicio],
                ['titulo' => 'Por fisioterapeuta', 'columnas' => ['Fisioterapeuta', 'Pagos', 'Sesiones', 'Recargos', 'Total'], 'formatos' => ['texto', 'entero', 'moneda', 'moneda', 'moneda'], 'filas' => $porFisio],
            ],
        ];
    }

    /**
     * Mismo reporte con cada celda como texto listo para mostrar (pantalla y PDF):
     * enteros sin decimales, horas con 2, % con 1 y montos como "Q 1,234.00" (QA F-05 / AF-05).
     */
    public static function formateado(array $r): array
    {
        foreach ($r['tablas'] as &$t) {
            $fmt = $t['formatos'] ?? [];
            $t['filas'] = array_map(fn ($fila) => array_map(fn ($v, $i) => self::celda($v, $fmt[$i] ?? 'texto'), $fila, array_keys($fila)), $t['filas']);
        }

        return $r;
    }

    public static function celda(mixed $v, string $formato): string
    {
        if (! is_numeric($v)) {
            return (string) $v;
        }

        return match ($formato) {
            'entero' => number_format((float) $v, 0),
            'horas' => number_format((float) $v, 2).' h',
            'pct' => number_format((float) $v, 1).' %',
            'moneda' => 'Q '.number_format((float) $v, 2),
            default => (string) $v,
        };
    }

    private function pct(float $parte, float $todo): float
    {
        return $todo > 0 ? round($parte * 100 / $todo, 1) : 0.0;
    }

    /** CSV para Excel (UTF-8 con BOM y separador ";", como lo espera Excel en español). */
    public function aCsv(array $r): string
    {
        $out = "\xEF\xBB\xBF";
        $linea = fn (array $celdas) => implode(';', array_map(fn ($v) => '"'.str_replace('"', '""', (string) $v).'"', $celdas))."\r\n";
        $out .= $linea([$r['titulo']]).$linea(["Del {$r['desde']} al {$r['hasta']}"]).$linea([]);
        foreach ($r['resumen'] as $s) {
            $out .= $linea([$s['etiqueta'], $s['valor']]);
        }
        foreach ($r['tablas'] as $t) {
            $out .= $linea([]).$linea([$t['titulo']]).$linea($t['columnas']);
            foreach ($t['filas'] as $f) {
                $out .= $linea($f);
            }
        }

        return $out;
    }
}
