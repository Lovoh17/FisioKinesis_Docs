<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Controllers\Controller;
use App\Models\Servicio;
use App\Services\TarifaService;
use Carbon\CarbonImmutable;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\Rule;

/** M12 · Catálogos, precios con vigencia y feriados (RF-12, RF-49, RF-54). */
class CatalogoController extends Controller
{
    /** Todos los catálogos en una sola llamada (para llenar formularios). */
    public function index(): JsonResponse
    {
        $precios = TarifaService::preciosPorServicio();

        return response()->json([
            'servicios' => DB::table('servicios')->where('activo', true)->orderBy('id')->get()->map(fn ($s) => [
                'id' => $s->id, 'nombre' => $s->nombre, 'descripcion' => $s->descripcion, 'duracionMin' => (int) $s->duracion_min,
                'reservableOnline' => (bool) $s->reservable_online,
                'precios' => $precios[$s->id] ?? (object) [],
            ]),
            'modalidades' => DB::table('modalidades')->get()->map(fn ($m) => [
                'codigo' => $m->codigo, 'nombre' => $m->nombre, 'bufferMin' => (int) $m->buffer_min,
            ]),
            'consultorios' => DB::table('consultorios')->where('activo', true)->get(['id', 'codigo', 'nombre']),
            'especialidades' => DB::table('especialidades')->where('activo', true)->orderBy('nombre')->get(['id', 'nombre']),
            'tecnicas' => DB::table('tecnicas')->where('activo', true)->orderBy('nombre')->get(['id', 'nombre']),
            'metodosPago' => DB::table('metodos_pago')->where('activo', true)->get()->map(fn ($m) => [
                'codigo' => $m->codigo, 'nombre' => $m->nombre, 'enLinea' => (bool) $m->en_linea,
            ]),
            'motivosCancelacion' => DB::table('motivos_cancelacion')->get(['id', 'nombre', 'aplica_a as aplicaA']),
            'tiposAusencia' => DB::table('tipos_ausencia')->get(['id', 'nombre']),
            'estadosCita' => DB::table('estados_cita')->orderBy('orden')->get()->map(fn ($e) => [
                'codigo' => $e->codigo, 'nombre' => $e->nombre, 'color' => $e->color, 'esFinal' => (bool) $e->es_final,
            ]),
        ]);
    }

    /** Nuevo precio con vigencia: cierra el anterior el día previo (RN-22: no se editan precios pasados). */
    public function storePrecio(Request $request, Servicio $servicio): JsonResponse
    {
        $d = $request->validate([
            'modalidad' => ['required', Rule::exists('servicio_modalidad', 'modalidad')->where('servicio_id', $servicio->id)],
            'precio' => ['required', 'numeric', 'min:0'],
            'vigenteDesde' => ['required', 'date_format:Y-m-d'],
        ]);

        DB::transaction(function () use ($servicio, $d) {
            DB::table('servicio_precios')->where(['servicio_id' => $servicio->id, 'modalidad' => $d['modalidad']])
                ->where('vigente_desde', '>=', $d['vigenteDesde'])->delete();
            DB::table('servicio_precios')->where(['servicio_id' => $servicio->id, 'modalidad' => $d['modalidad']])
                ->where(fn ($q) => $q->whereNull('vigente_hasta')->orWhere('vigente_hasta', '>=', $d['vigenteDesde']))
                ->update(['vigente_hasta' => CarbonImmutable::parse($d['vigenteDesde'])->subDay()->toDateString()]);
            DB::table('servicio_precios')->insert([
                'servicio_id' => $servicio->id, 'modalidad' => $d['modalidad'],
                'precio' => $d['precio'], 'vigente_desde' => $d['vigenteDesde'],
            ]);
        });

        return response()->json(['ok' => true], 201);
    }

    public function feriados(): JsonResponse
    {
        return response()->json(['data' => DB::table('feriados')->orderBy('fecha')->get()->map(fn ($f) => [
            'fecha' => $f->fecha, 'nombre' => $f->nombre, 'cierraClinica' => (bool) $f->cierra_clinica,
        ])]);
    }

    public function storeFeriado(Request $request): JsonResponse
    {
        $d = $request->validate([
            'fecha' => ['required', 'date_format:Y-m-d', 'unique:feriados,fecha'],
            'nombre' => ['required', 'string', 'max:100'],
            'cierraClinica' => ['boolean'],
        ]);
        DB::table('feriados')->insert(['fecha' => $d['fecha'], 'nombre' => $d['nombre'], 'cierra_clinica' => $d['cierraClinica'] ?? true]);

        return response()->json(['ok' => true], 201);
    }

    public function destroyFeriado(string $fecha): JsonResponse
    {
        abort_unless(DB::table('feriados')->where('fecha', $fecha)->delete(), 404);

        return response()->json(['ok' => true]);
    }
}
