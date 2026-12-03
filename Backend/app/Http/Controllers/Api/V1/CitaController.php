<?php

namespace App\Http\Controllers\Api\V1;

use App\Exceptions\ApiException;
use App\Http\Controllers\Controller;
use App\Services\CitaService;
use App\Support\Presentador;
use App\Support\Tiempo;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

/** M04 · Citas desde la clínica (RF-13 a RF-20). */
class CitaController extends Controller
{
    public function __construct(private CitaService $citas) {}

    public function index(Request $request): JsonResponse
    {
        $d = $request->validate([
            'desde' => ['required', 'date'], 'hasta' => ['required', 'date', 'after:desde'],
            'fisioterapeutaId' => ['nullable', 'integer'], 'consultorioId' => ['nullable', 'integer'],
            'estado' => ['nullable', 'string'], 'pacienteId' => ['nullable', 'integer'],
        ]);
        $u = $request->user();
        $fisio = $u->esPersonalClinica() ? ($d['fisioterapeutaId'] ?? null) : ($u->fisioterapeuta?->id ?? 0);

        $ids = DB::table('citas')
            ->where('inicio', '>=', Tiempo::db(Tiempo::utc($d['desde'])))->where('inicio', '<', Tiempo::db(Tiempo::utc($d['hasta'])))
            ->when($fisio, fn ($q) => $q->where('fisioterapeuta_id', $fisio))
            ->when($d['consultorioId'] ?? null, fn ($q, $v) => $q->where('consultorio_id', $v))
            ->when($d['estado'] ?? null, fn ($q, $v) => $q->where('estado', $v))
            ->when($d['pacienteId'] ?? null, fn ($q, $v) => $q->where('paciente_id', $v))
            ->orderBy('inicio')->pluck('id');

        return response()->json(['data' => $ids->map(fn ($id) => Presentador::cita($id))]);
    }

    public function store(Request $request): JsonResponse
    {
        $d = $request->validate([
            'pacienteId' => ['required', 'integer', 'exists:pacientes,id'],
            'servicioId' => ['required', 'integer', 'exists:servicios,id'],
            'modalidad' => ['required', 'exists:modalidades,codigo'],
            'inicio' => ['required', 'date'],
            'fisioterapeutaId' => ['nullable', 'integer', 'exists:fisioterapeutas,id'],
            'fisioElegido' => ['boolean'],
            'consultorioId' => ['nullable', 'integer', 'exists:consultorios,id'],
            'direccionId' => ['nullable', 'integer'],
            'centroHospitalarioId' => ['nullable', 'integer', 'exists:centros_hospitalarios,id'],
            'habitacion' => ['nullable', 'string', 'max:20'],
            'planId' => ['nullable', 'integer', 'exists:planes_tratamiento,id'],
            'duracionMin' => ['nullable', 'integer', 'between:15,240', 'multiple_of:15'],
            'notas' => ['nullable', 'string', 'max:500'],
        ]);

        $cita = $this->citas->crear([
            'paciente_id' => $d['pacienteId'], 'servicio_id' => $d['servicioId'], 'modalidad' => $d['modalidad'],
            'inicio' => $d['inicio'], 'fisioterapeuta_id' => $d['fisioterapeutaId'] ?? null,
            'fisio_elegido' => ($d['fisioElegido'] ?? false) && ! empty($d['fisioterapeutaId']),
            'consultorio_id' => $d['consultorioId'] ?? null, 'direccion_id' => $d['direccionId'] ?? null,
            'centro_hospitalario_id' => $d['centroHospitalarioId'] ?? null, 'habitacion' => $d['habitacion'] ?? null,
            'plan_id' => $d['planId'] ?? null, 'duracion_min' => $d['duracionMin'] ?? null, 'notas' => $d['notas'] ?? null,
        ], $request->user()->id, 'RECEPCION');

        return response()->json(Presentador::cita($cita->id), 201);
    }

    /** RF-20 · Citas recurrentes. */
    public function storeRecurrentes(Request $request): JsonResponse
    {
        $d = $request->validate([
            'pacienteId' => ['required', 'integer', 'exists:pacientes,id'],
            'servicioId' => ['required', 'integer', 'exists:servicios,id'],
            'modalidad' => ['required', 'exists:modalidades,codigo'],
            'fisioterapeutaId' => ['required', 'integer', 'exists:fisioterapeutas,id'],
            'fisioElegido' => ['boolean'],
            'fechaInicio' => ['required', 'date_format:Y-m-d'],
            'hora' => ['required', 'date_format:H:i'],
            'diasSemana' => ['required', 'array', 'min:1'],
            'diasSemana.*' => ['integer', 'between:1,7'],
            'sesiones' => ['required', 'integer', 'between:1,30'],
            'planId' => ['nullable', 'integer', 'exists:planes_tratamiento,id'],
            'direccionId' => ['nullable', 'integer'],
            'centroHospitalarioId' => ['nullable', 'integer', 'exists:centros_hospitalarios,id'],
            'notas' => ['nullable', 'string', 'max:500'],
        ]);

        $r = $this->citas->crearSerie([
            'paciente_id' => $d['pacienteId'], 'servicio_id' => $d['servicioId'], 'modalidad' => $d['modalidad'],
            'fisioterapeuta_id' => $d['fisioterapeutaId'], 'fisio_elegido' => $d['fisioElegido'] ?? false,
            'plan_id' => $d['planId'] ?? null, 'direccion_id' => $d['direccionId'] ?? null,
            'centro_hospitalario_id' => $d['centroHospitalarioId'] ?? null, 'notas' => $d['notas'] ?? null,
        ], $d['fechaInicio'], $d['hora'], array_map('intval', $d['diasSemana']), (int) $d['sesiones'], $request->user()->id, 'RECEPCION');

        return response()->json($r + ['solicitadas' => (int) $d['sesiones']], $r['creadas'] ? 201 : 422);
    }

    public function show(Request $request, int $id): JsonResponse
    {
        $this->autorizar($request, $id);
        $out = Presentador::cita($id);
        $out['historial'] = DB::table('cita_historial')->where('cita_id', $id)->orderBy('id')->get()
            ->map(fn ($h) => ['de' => $h->estado_anterior, 'a' => $h->estado_nuevo, 'comentario' => $h->comentario, 'usuarioId' => $h->usuario_id, 'fecha' => Tiempo::iso($h->created_at)]);
        $out['cancelacion'] = DB::table('cita_cancelaciones')->where('cita_id', $id)->first();
        $out['asistencia'] = DB::table('cita_asistencias')->where('cita_id', $id)->first();

        return response()->json($out);
    }

    public function reprogramar(Request $request, int $id): JsonResponse
    {
        $d = $request->validate([
            'inicio' => ['required', 'date'],
            'fisioterapeutaId' => ['nullable', 'integer', 'exists:fisioterapeutas,id'],
            'consultorioId' => ['nullable', 'integer', 'exists:consultorios,id'],
        ]);
        $nueva = $this->citas->reprogramar($id, $d['inicio'], $d['fisioterapeutaId'] ?? null, $d['consultorioId'] ?? null, $request->user()->id);

        return response()->json(Presentador::cita($nueva->id), 201);
    }

    public function cancelar(Request $request, int $id): JsonResponse
    {
        $d = $request->validate([
            'motivoId' => ['required', 'integer', 'exists:motivos_cancelacion,id'],
            'canceladoPor' => ['required', 'in:PACIENTE,CLINICA'],
            'detalle' => ['nullable', 'string', 'max:255'],
        ]);
        $this->citas->cancelar($id, $d['motivoId'], $d['canceladoPor'], $d['detalle'] ?? null, $request->user()->id);

        return response()->json(Presentador::cita($id) + ['cancelacion' => DB::table('cita_cancelaciones')->where('cita_id', $id)->first()]);
    }

    public function confirmar(Request $request, int $id): JsonResponse
    {
        $this->citas->transicionar($id, 'CONFIRMADA', $request->user()->id, 'Confirmada', $request->integer('version') ?: null);

        return response()->json(Presentador::cita($id));
    }

    public function checkIn(Request $request, int $id): JsonResponse
    {
        $this->autorizar($request, $id);
        $this->citas->checkIn($id, $request->user()->id);

        return response()->json(Presentador::cita($id) + ['asistencia' => DB::table('cita_asistencias')->where('cita_id', $id)->first()]);
    }

    public function noShow(Request $request, int $id): JsonResponse
    {
        $this->citas->transicionar($id, 'NO_ASISTIO', $request->user()->id, 'No se presentó');

        return response()->json(Presentador::cita($id));
    }

    /** Un fisio solo opera sus propias citas. */
    private function autorizar(Request $request, int $id): void
    {
        $cita = DB::table('citas')->find($id) ?? abort(404);
        $u = $request->user();
        if (! $u->esPersonalClinica() && $u->fisioterapeuta?->id !== (int) $cita->fisioterapeuta_id) {
            throw ApiException::prohibido();
        }
    }
}
