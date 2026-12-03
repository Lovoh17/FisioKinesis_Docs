<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Controllers\Controller;
use App\Services\CitaService;
use App\Services\DisponibilidadService;
use App\Services\ReservaPortalService;
use App\Services\TarifaService;
use App\Support\Presentador;
use App\Support\Tiempo;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

/** M09 + M10 · Portal del paciente (RF-37 a RF-47). Rol PACIENTE. */
class PortalController extends Controller
{
    public function __construct(
        private ReservaPortalService $portal,
        private DisponibilidadService $disp,
        private CitaService $citas,
    ) {}

    public function servicios(): JsonResponse
    {
        $precios = TarifaService::preciosPorServicio();

        return response()->json(['data' => DB::table('servicios')->where(['activo' => true, 'reservable_online' => true])->orderBy('id')->get()
            ->map(fn ($s) => [
                'id' => $s->id, 'nombre' => $s->nombre, 'descripcion' => $s->descripcion, 'duracionMin' => (int) $s->duracion_min,
                'precios' => collect($precios[$s->id] ?? [])->except('HOSPITAL'),   // hospital solo vía clínica
            ])]);
    }

    /** Fisios que ofrecen el servicio, con su recargo por elegirlos (RF-41). */
    public function fisioterapeutas(Request $request): JsonResponse
    {
        $d = $request->validate(['servicioId' => ['required', 'integer'], 'modalidad' => ['nullable', 'in:CLINICA,DOMICILIO']]);
        $ids = DB::table('fisioterapeutas as f')->join('fisioterapeuta_servicio as fs', 'fs.fisioterapeuta_id', '=', 'f.id')
            ->where('fs.servicio_id', $d['servicioId'])->where(['f.activo' => true, 'f.acepta_reserva_online' => true])
            ->when(($d['modalidad'] ?? 'CLINICA') === 'DOMICILIO', fn ($q) => $q->where('f.atiende_domicilio', true))
            ->orderBy('f.id')->pluck('f.id');

        return response()->json([
            'cualquiera' => ['recargoEleccion' => 0, 'descripcion' => 'Primer horario libre, sin recargo'],
            'data' => $ids->map(fn ($id) => collect(Presentador::fisio($id))->only(['id', 'nombre', 'biografia', 'fotoUrl', 'especialidades', 'atiendeDomicilio', 'recargoEleccion'])),
        ]);
    }

    public function disponibilidad(Request $request): JsonResponse
    {
        $d = $request->validate([
            'servicioId' => ['required', 'integer'],
            'modalidad' => ['required', 'in:CLINICA,DOMICILIO'],
            'fisioterapeutaId' => ['nullable', 'integer'],
            'desde' => ['nullable', 'date_format:Y-m-d'],
            'dias' => ['nullable', 'integer', 'between:1,14'],
        ]);

        return response()->json(['data' => $this->disp->horariosLibres(
            (int) $d['servicioId'], $d['modalidad'], $d['fisioterapeutaId'] ?? null,
            $d['desde'] ?? Tiempo::hoyLocal(), (int) ($d['dias'] ?? 7), true,
        )]);
    }

    public function reservar(Request $request): JsonResponse
    {
        $d = $request->validate([
            'servicioId' => ['required', 'integer', 'exists:servicios,id'],
            'modalidad' => ['required', 'in:CLINICA,DOMICILIO'],
            'fisioterapeutaId' => ['nullable', 'integer', 'exists:fisioterapeutas,id'],
            'inicio' => ['required', 'date'],
            'pago' => ['required', 'in:ONLINE,EN_CLINICA'],
            'direccionId' => ['nullable', 'integer', 'required_if:modalidad,DOMICILIO'],
        ]);

        return response()->json($this->portal->reservar($request->user(), $d), 201);
    }

    public function pagar(Request $request, int $id): JsonResponse
    {
        $d = $request->validate([
            'numero' => ['required', 'string', 'max:23'],
            'mesVence' => ['required', 'integer'],
            'anioVence' => ['required', 'integer'],
            'cvv' => ['required', 'string', 'max:4'],
            'titular' => ['required', 'string', 'max:80'],
        ]);

        return response()->json($this->portal->pagar($request->user(), $id, $d));
    }

    public function misCitas(Request $request): JsonResponse
    {
        $p = $this->portal->pacienteDe($request->user());
        $ids = DB::table('citas')->where('paciente_id', $p->id)->whereNotIn('estado', ['EXPIRADA'])->orderByDesc('inicio')->pluck('id');
        $ahora = Tiempo::ahora()->format('Y-m-d\TH:i:s\Z');
        $citas = $ids->map(fn ($id) => Presentador::cita($id));

        return response()->json([
            'proximas' => $citas->filter(fn ($c) => $c['inicio'] >= $ahora && in_array($c['estado'], ['PENDIENTE_PAGO', 'PROGRAMADA', 'CONFIRMADA'], true))->sortBy('inicio')->values(),
            'historial' => $citas->reject(fn ($c) => $c['inicio'] >= $ahora && in_array($c['estado'], ['PENDIENTE_PAGO', 'PROGRAMADA', 'CONFIRMADA'], true))->values(),
        ]);
    }

    public function cancelar(Request $request, int $id): JsonResponse
    {
        $d = $request->validate(['motivoId' => ['nullable', 'integer', 'exists:motivos_cancelacion,id'], 'detalle' => ['nullable', 'string', 'max:255']]);

        return response()->json($this->portal->cancelar($request->user(), $id, $d['motivoId'] ?? null, $d['detalle'] ?? null));
    }

    public function reprogramar(Request $request, int $id): JsonResponse
    {
        $d = $request->validate(['inicio' => ['required', 'date']]);
        $p = $this->portal->pacienteDe($request->user());
        DB::table('citas')->where(['id' => $id, 'paciente_id' => $p->id])->exists() || abort(404);
        $nueva = $this->citas->reprogramar($id, $d['inicio'], null, null, $request->user()->id);

        return response()->json(Presentador::cita($nueva->id), 201);
    }

    public function misOrdenes(Request $request): JsonResponse
    {
        $p = $this->portal->pacienteDe($request->user());
        $ids = DB::table('ordenes')->where('paciente_id', $p->id)->orderByDesc('id')->pluck('id');

        return response()->json(['data' => $ids->map(fn ($id) => Presentador::orden($id))]);
    }
}
