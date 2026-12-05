<?php

namespace App\Http\Controllers\Api\V1;

use App\Exceptions\ApiException;
use App\Http\Controllers\Controller;
use App\Models\Fisioterapeuta;
use App\Services\AuditoriaService;
use App\Services\HorarioService;
use App\Support\Parametros;
use App\Support\Presentador;
use App\Support\Tiempo;
use Carbon\CarbonImmutable;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

/** M05 · Fisioterapeutas, horarios con descansos y tarifas de elección (RF-09, RF-10, RF-49, RF-53). */
class FisioterapeutaController extends Controller
{
    public function __construct(private HorarioService $horarios, private AuditoriaService $auditoria) {}

    public function index(Request $request): JsonResponse
    {
        $ids = DB::table('fisioterapeutas as f')
            ->when($request->query('servicioId'), fn ($q, $s) => $q->join('fisioterapeuta_servicio as fs', 'fs.fisioterapeuta_id', '=', 'f.id')->where('fs.servicio_id', $s))
            ->when($request->boolean('domicilio'), fn ($q) => $q->where('f.atiende_domicilio', true))
            ->where('f.activo', true)->orderBy('f.id')->pluck('f.id');

        return response()->json(['data' => $ids->map(fn ($id) => Presentador::fisio($id))]);
    }

    public function show(Fisioterapeuta $fisioterapeuta): JsonResponse
    {
        return response()->json(Presentador::fisio($fisioterapeuta->id));
    }

    public function horarios(Request $request, Fisioterapeuta $fisioterapeuta): JsonResponse
    {
        $this->puedeVer($request, $fisioterapeuta);
        $fecha = $request->query('fecha', Tiempo::hoyLocal());

        return response()->json(['fecha' => $fecha, 'bloques' => $this->horarios->vigente($fisioterapeuta->id, $fecha)]);
    }

    public function actualizarHorarios(Request $request, Fisioterapeuta $fisioterapeuta): JsonResponse
    {
        $d = $request->validate([
            'vigenteDesde' => ['required', 'date_format:Y-m-d', 'after_or_equal:'.Tiempo::hoyLocal()],
            'bloques' => ['required', 'array', 'min:1'],
            'bloques.*.diaSemana' => ['required', 'integer', 'between:1,7'],
            'bloques.*.horaInicio' => ['required', 'date_format:H:i'],
            'bloques.*.horaFin' => ['required', 'date_format:H:i'],
            'bloques.*.descansos' => ['array'],
            'bloques.*.descansos.*.horaInicio' => ['required', 'date_format:H:i'],
            'bloques.*.descansos.*.horaFin' => ['required', 'date_format:H:i'],
            'bloques.*.descansos.*.descripcion' => ['nullable', 'string', 'max:60'],
        ]);

        $afectadas = $this->horarios->reemplazar($fisioterapeuta->id, $d['vigenteDesde'], $d['bloques']);

        return response()->json([
            'bloques' => $this->horarios->vigente($fisioterapeuta->id, $d['vigenteDesde']),
            'citasAfectadas' => $afectadas,
        ]);
    }

    public function storeTarifa(Request $request, Fisioterapeuta $fisioterapeuta): JsonResponse
    {
        // QA RF-01: un recargo de Q 1,000 se guardó por error. Tope duro y confirmación para montos altos.
        $max = Parametros::int('recargo_eleccion_max', 500);
        $aviso = Parametros::int('recargo_eleccion_aviso', 100);
        $d = $request->validate([
            'monto' => ['required', 'numeric', 'min:0', 'max:'.$max],
            'vigenteDesde' => ['required', 'date_format:Y-m-d'],
            'confirmar' => ['boolean'],
        ], ['monto.max' => "El recargo no puede pasar de Q {$max}."]);
        if ((float) $d['monto'] > $aviso && ! $request->boolean('confirmar')) {
            throw \Illuminate\Validation\ValidationException::withMessages(['monto' => ["El recargo de Q {$d['monto']} es alto. Confírmelo para guardarlo."]]);
        }
        $antes = \App\Services\TarifaService::recargo($fisioterapeuta->id, $d['vigenteDesde']);

        DB::transaction(function () use ($fisioterapeuta, $d, $antes, $request) {
            $this->auditoria->registrar('UPDATE', 'tarifas_eleccion_fisio', $fisioterapeuta->id,
                ['monto' => $antes], ['monto' => (float) $d['monto'], 'vigente_desde' => $d['vigenteDesde']], $request->user()->id);
            DB::table('tarifas_eleccion_fisio')->where('fisioterapeuta_id', $fisioterapeuta->id)
                ->where('vigente_desde', '>=', $d['vigenteDesde'])->delete();
            DB::table('tarifas_eleccion_fisio')->where('fisioterapeuta_id', $fisioterapeuta->id)
                ->where(fn ($q) => $q->whereNull('vigente_hasta')->orWhere('vigente_hasta', '>=', $d['vigenteDesde']))
                ->update(['vigente_hasta' => CarbonImmutable::parse($d['vigenteDesde'])->subDay()->toDateString()]);
            DB::table('tarifas_eleccion_fisio')->insert([
                'fisioterapeuta_id' => $fisioterapeuta->id, 'monto' => $d['monto'], 'vigente_desde' => $d['vigenteDesde'],
            ]);
        });

        return response()->json(Presentador::fisio($fisioterapeuta->id), 201);
    }

    /** Admin/recepción ven a todos; un fisio solo su propio horario. */
    private function puedeVer(Request $request, Fisioterapeuta $f): void
    {
        $u = $request->user();
        if (! $u->esPersonalClinica() && $u->fisioterapeuta?->id !== $f->id) {
            throw ApiException::prohibido();
        }
    }
}
