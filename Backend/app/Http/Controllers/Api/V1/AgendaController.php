<?php

namespace App\Http\Controllers\Api\V1;

use App\Exceptions\ApiException;
use App\Http\Controllers\Controller;
use App\Services\DisponibilidadService;
use App\Support\Presentador;
use App\Support\Tiempo;
use Carbon\CarbonImmutable;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

/** M04 · Horarios libres y datos del calendario (RF-15, RF-16, RF-52). */
class AgendaController extends Controller
{
    public function __construct(private DisponibilidadService $disp) {}

    public function disponibilidad(Request $request): JsonResponse
    {
        $d = $request->validate([
            'servicioId' => ['required', 'integer'],
            'modalidad' => ['required', 'exists:modalidades,codigo'],
            'fisioterapeutaId' => ['nullable', 'integer', 'exists:fisioterapeutas,id'],
            'desde' => ['nullable', 'date_format:Y-m-d'],
            'dias' => ['nullable', 'integer', 'between:1,14'],
        ]);

        return response()->json(['data' => $this->disp->horariosLibres(
            (int) $d['servicioId'], $d['modalidad'], $d['fisioterapeutaId'] ?? null,
            $d['desde'] ?? Tiempo::hoyLocal(), (int) ($d['dias'] ?? 7), false,
        )]);
    }

    /**
     * Todo lo que el calendario necesita para pintar días/semanas:
     * por día y fisio → bloques laborales, descansos, ausencias; feriados; y las citas.
     */
    public function calendario(Request $request): JsonResponse
    {
        $d = $request->validate([
            'desde' => ['required', 'date_format:Y-m-d'],
            'hasta' => ['required', 'date_format:Y-m-d', 'after_or_equal:desde'],
            'fisioterapeutaId' => ['nullable', 'integer'],
        ]);
        $desde = CarbonImmutable::parse($d['desde']);
        $hasta = CarbonImmutable::parse($d['hasta']);
        if ($desde->diffInDays($hasta) > 31) {
            throw ApiException::regla('RANGO_INVALIDO', 'El rango máximo es de 31 días.');
        }

        $u = $request->user();
        $fisioFiltro = $u->esPersonalClinica() ? ($d['fisioterapeutaId'] ?? null) : ($u->fisioterapeuta?->id ?? 0);
        $fisios = DB::table('fisioterapeutas')->where('activo', true)
            ->when($fisioFiltro, fn ($q) => $q->where('id', $fisioFiltro))->orderBy('id')->pluck('id');

        [$ini] = Tiempo::rangoDia($desde->toDateString());
        [, $fin] = Tiempo::rangoDia($hasta->toDateString());

        $ausencias = DB::table('fisioterapeuta_ausencias')->where('estado', 'APROBADA')
            ->whereIn('fisioterapeuta_id', $fisios)->where('fin', '>', Tiempo::db($ini))->where('inicio', '<', Tiempo::db($fin))->get();
        $feriados = DB::table('feriados')->whereBetween('fecha', [$desde->toDateString(), $hasta->toDateString()])->get()->keyBy('fecha');

        $dias = [];
        for ($f = $desde; $f <= $hasta; $f = $f->addDay()) {
            $fecha = $f->toDateString();
            [$dIni, $dFin] = Tiempo::rangoDia($fecha);
            $dias[] = [
                'fecha' => $fecha,
                'feriado' => isset($feriados[$fecha]) ? ['nombre' => $feriados[$fecha]->nombre, 'cierraClinica' => (bool) $feriados[$fecha]->cierra_clinica] : null,
                'fisioterapeutas' => $fisios->map(fn ($fid) => [
                    'id' => $fid,
                    'bloques' => $this->disp->bloquesDelDia($fid, $fecha)->map(fn ($b) => [
                        'inicio' => $b->inicio, 'fin' => $b->fin,
                        'descansos' => $b->descansos->map(fn ($x) => ['inicio' => $x->inicio, 'fin' => $x->fin, 'descripcion' => $x->descripcion])->all(),
                    ])->all(),
                    'ausencias' => $ausencias->where('fisioterapeuta_id', $fid)
                        ->filter(fn ($a) => $a->inicio < Tiempo::db($dFin) && $a->fin > Tiempo::db($dIni))
                        ->map(fn ($a) => ['inicio' => Tiempo::iso($a->inicio), 'fin' => Tiempo::iso($a->fin), 'motivo' => $a->motivo])->values()->all(),
                ])->all(),
            ];
        }

        $citas = DB::table('citas')->where('inicio', '>=', Tiempo::db($ini))->where('inicio', '<', Tiempo::db($fin))
            ->whereIn('fisioterapeuta_id', $fisios)->whereNotIn('estado', ['EXPIRADA'])->orderBy('inicio')->pluck('id');

        return response()->json([
            'zonaHoraria' => Tiempo::ZONA,
            'fisioterapeutas' => $fisios->map(fn ($id) => Presentador::fisio($id))->all(),
            'dias' => $dias,
            'citas' => $citas->map(fn ($id) => Presentador::cita($id))->all(),
        ]);
    }
}
