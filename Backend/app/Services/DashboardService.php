<?php

namespace App\Services;

use App\Support\Parametros;
use App\Support\Presentador;
use App\Support\Tiempo;
use Carbon\CarbonImmutable;
use Illuminate\Support\Facades\DB;

/** M03 · Indicadores del dashboard (RF-51) y métricas de calidad. */
class DashboardService
{
    private const OCUPAN = ['PENDIENTE_PAGO', 'PROGRAMADA', 'CONFIRMADA', 'EN_CURSO', 'COMPLETADA'];

    public function __construct(private DisponibilidadService $disp) {}

    /** @param ?int $fisioId  null = toda la clínica; un id = solo ese fisio */
    public function resumen(string $fechaLocal, ?int $fisioId, bool $verFinanzas, ?int $miFisioId = null): array
    {
        [$ini, $fin] = Tiempo::rangoDia($fechaLocal);
        $citasDia = DB::table('citas')   // todas las del día, cualquier estado
            ->where('inicio', '>=', Tiempo::db($ini))->where('inicio', '<', Tiempo::db($fin))
            ->when($fisioId, fn ($q) => $q->where('fisioterapeuta_id', $fisioId))
            ->where('estado', '<>', 'EXPIRADA')->get();

        $porEstado = DB::table('estados_cita')->orderBy('orden')->pluck('codigo')
            ->mapWithKeys(fn ($e) => [$e => $citasDia->where('estado', $e)->count()])->reject(fn ($n, $e) => $e === 'EXPIRADA');

        $hace30 = Tiempo::ahora()->subDays(30);
        $ult30 = DB::table('citas')->where('inicio', '>=', Tiempo::db($hace30))->where('inicio', '<', Tiempo::db(Tiempo::ahora()))
            ->when($fisioId, fn ($q) => $q->where('fisioterapeuta_id', $fisioId));
        $completadas = (clone $ult30)->where('estado', 'COMPLETADA')->count();
        $noShows = (clone $ult30)->where('estado', 'NO_ASISTIO')->count();

        $out = [
            'fecha' => $fechaLocal,
            'alcance' => $fisioId ? 'FISIOTERAPEUTA' : 'CLINICA',
            'citasHoy' => ['total' => $citasDia->whereNotIn('estado', ['CANCELADA', 'REPROGRAMADA'])->count(), 'porEstado' => $porEstado],
            'ocupacion' => $this->ocupacion($fechaLocal, $fisioId, $citasDia),
            'noShow30d' => [
                'completadas' => $completadas, 'noShows' => $noShows,
                'tasa' => ($completadas + $noShows) ? round($noShows * 100 / ($completadas + $noShows), 1) : 0.0,
            ],
            'proximasCitas' => $this->disp->citasActivas()->where('inicio', '>=', Tiempo::db(Tiempo::ahora()))
                ->when($fisioId, fn ($q) => $q->where('fisioterapeuta_id', $fisioId))
                ->orderBy('inicio')->limit(5)->pluck('id')->map(fn ($id) => Presentador::cita($id))->all(),
        ];

        // QA AD-05 / RD-02: citas que ya terminaron y siguen abiertas (últimos 7 días) para que se marquen
        $abiertas = DB::table('citas')->whereIn('estado', ['PROGRAMADA', 'CONFIRMADA', 'EN_CURSO'])
            ->where('fin', '<', Tiempo::db(Tiempo::ahora()))->where('inicio', '>=', Tiempo::db(Tiempo::ahora()->subDays(7)))
            ->when($fisioId, fn ($q) => $q->where('fisioterapeuta_id', $fisioId));
        $out['porCerrarTotal'] = (clone $abiertas)->count();
        $out['porCerrar'] = (clone $abiertas)->orderBy('inicio')->limit(8)->pluck('id')->map(fn ($id) => Presentador::cita($id))->all();

        // QA AD-06: un fisio que también es admin/recepción ve el resumen de la clínica y además sus citas del día
        if ($miFisioId && $miFisioId !== $fisioId) {
            $out['misCitasHoy'] = DB::table('citas')->where('fisioterapeuta_id', $miFisioId)
                ->where('inicio', '>=', Tiempo::db($ini))->where('inicio', '<', Tiempo::db($fin))
                ->whereNotIn('estado', ['EXPIRADA', 'CANCELADA', 'REPROGRAMADA'])
                ->orderBy('inicio')->pluck('id')->map(fn ($id) => Presentador::cita($id))->all();
        }

        if ($verFinanzas) {
            [$mesIni] = Tiempo::rangoDia(CarbonImmutable::parse($fechaLocal)->startOfMonth()->toDateString());
            $sumar = fn ($desde, $hasta) => round((float) DB::table('pagos')->where('estado', 'APROBADO')
                ->where('pagado_at', '>=', Tiempo::db($desde))->where('pagado_at', '<', Tiempo::db($hasta))->sum('monto'), 2);
            $canal = DB::table('citas')->where('created_at', '>=', Tiempo::db($hace30))->whereNotIn('estado', ['EXPIRADA'])
                ->selectRaw('canal_reserva, count(*) as n')->groupBy('canal_reserva')->pluck('n', 'canal_reserva');
            $totalCanal = max(1, $canal->sum());

            $out['ingresos'] = ['hoy' => $sumar($ini, $fin), 'mes' => $sumar($mesIni, $fin)];
            $out['porCobrar'] = round((float) DB::table('v_orden_saldo')->where('estado', 'ABIERTA')->whereRaw('saldo > 0.004')->sum('saldo'), 2);
            $out['reservasPorCanal30d'] = [
                'PORTAL' => (int) ($canal['PORTAL'] ?? 0), 'RECEPCION' => (int) ($canal['RECEPCION'] ?? 0),
                'porcentajePortal' => round(($canal['PORTAL'] ?? 0) * 100 / $totalCanal, 1),
            ];
        }

        if (! $fisioId) {
            $out['alertas'] = $this->alertas($ini, $fin);
        }

        return $out;
    }

    /** Minutos reservados ÷ minutos laborales (bloques − descansos) del día. */
    private function ocupacion(string $fechaLocal, ?int $fisioId, $citasDia): array
    {
        $fisios = DB::table('fisioterapeutas')->where('activo', true)->when($fisioId, fn ($q) => $q->where('id', $fisioId))->pluck('id');
        $min = fn (string $a, string $b) => (strtotime("1970-01-01 {$b} UTC") - strtotime("1970-01-01 {$a} UTC")) / 60;

        $disponibles = 0;
        foreach ($fisios as $fid) {
            foreach ($this->disp->bloquesDelDia($fid, $fechaLocal) as $b) {
                $disponibles += $min($b->inicio, $b->fin) - $b->descansos->sum(fn ($d) => $min($d->inicio, $d->fin));
            }
        }
        if ($this->disp->esFeriado($fechaLocal)) {
            $disponibles = 0;
        }
        $reservados = $citasDia->whereIn('estado', self::OCUPAN)->whereIn('fisioterapeuta_id', $fisios)
            ->sum(fn ($c) => (strtotime($c->fin.' UTC') - strtotime($c->inicio.' UTC')) / 60);

        return [
            'minutosDisponibles' => (int) $disponibles,
            'minutosReservados' => (int) $reservados,
            'porcentaje' => $disponibles ? round($reservados * 100 / $disponibles, 1) : 0.0,
        ];
    }

    private function alertas(CarbonImmutable $ini, CarbonImmutable $fin): array
    {
        $limite = Parametros::int('no_show_limite', 3);
        $desde = Tiempo::ahora()->subDays(Parametros::int('no_show_ventana_dias', 90));
        $reincidentes = DB::table('citas')->where('estado', 'NO_ASISTIO')->where('inicio', '>=', Tiempo::db($desde))
            ->selectRaw('paciente_id, count(*) as n')->groupBy('paciente_id')->havingRaw('count(*) >= ?', [$limite])->get();

        return [
            'pacientesConInasistencias' => $reincidentes->map(fn ($r) => ['pacienteId' => $r->paciente_id, 'noShows' => (int) $r->n])->values(),
            'ausenciasPorAprobar' => DB::table('fisioterapeuta_ausencias')->where('estado', 'SOLICITADA')->count(),
            'pagosRechazadosHoy' => DB::table('pagos')->where('estado', 'RECHAZADO')
                ->where('created_at', '>=', Tiempo::db($ini))->where('created_at', '<', Tiempo::db($fin))->count(),
            'retencionesPendientes' => DB::table('citas')->where('estado', 'PENDIENTE_PAGO')->count(),
        ];
    }
}
