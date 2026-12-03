<?php

namespace App\Http\Controllers\Api\V1;

use App\Exceptions\ApiException;
use App\Http\Controllers\Controller;
use App\Models\Rol;
use App\Support\Tiempo;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

/** M05 · Ausencias de fisioterapeutas (RF-11, RF-57). */
class AusenciaController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        $u = $request->user();
        $fisioId = $u->esPersonalClinica() ? $request->query('fisioterapeutaId') : $u->fisioterapeuta?->id;

        $rows = DB::table('fisioterapeuta_ausencias')
            ->when($fisioId, fn ($q) => $q->where('fisioterapeuta_id', $fisioId))
            ->when($request->query('estado'), fn ($q, $e) => $q->where('estado', $e))
            ->orderBy('inicio')->get();

        return response()->json(['data' => $rows->map(fn ($a) => $this->formato($a))]);
    }

    /** Admin/recepción la registran aprobada; un fisio la solicita para sí mismo. */
    public function store(Request $request): JsonResponse
    {
        $u = $request->user();
        $d = $request->validate([
            'fisioterapeutaId' => ['nullable', 'integer', 'exists:fisioterapeutas,id'],
            'tipoAusenciaId' => ['required', 'integer', 'exists:tipos_ausencia,id'],
            'inicio' => ['required', 'date'],
            'fin' => ['required', 'date', 'after:inicio'],
            'motivo' => ['nullable', 'string', 'max:150'],
        ]);

        $personal = $u->esPersonalClinica();
        $fisioId = $personal ? ($d['fisioterapeutaId'] ?? null) : $u->fisioterapeuta?->id;
        if (! $fisioId) {
            throw ApiException::regla('FISIO_REQUERIDO', 'Indique el fisioterapeuta.');
        }

        $id = DB::table('fisioterapeuta_ausencias')->insertGetId([
            'fisioterapeuta_id' => $fisioId,
            'tipo_ausencia_id' => $d['tipoAusenciaId'],
            'inicio' => Tiempo::db(Tiempo::utc($d['inicio'])),
            'fin' => Tiempo::db(Tiempo::utc($d['fin'])),
            'motivo' => $d['motivo'] ?? null,
            'estado' => $personal ? 'APROBADA' : 'SOLICITADA',
            'registrado_por' => $u->id,
            'aprobado_por' => $personal ? $u->id : null,
        ]);

        return response()->json($this->formato(DB::table('fisioterapeuta_ausencias')->find($id)), 201);
    }

    public function resolver(Request $request, int $id, string $accion): JsonResponse
    {
        if (! $request->user()->tieneRol(Rol::ADMIN)) {
            throw ApiException::prohibido();
        }
        $a = DB::table('fisioterapeuta_ausencias')->find($id) ?? abort(404);
        if ($a->estado !== 'SOLICITADA') {
            throw ApiException::conflicto('AUSENCIA_RESUELTA', 'La solicitud ya fue resuelta.');
        }
        DB::table('fisioterapeuta_ausencias')->where('id', $id)->update([
            'estado' => $accion === 'aprobar' ? 'APROBADA' : 'RECHAZADA',
            'aprobado_por' => $request->user()->id,
        ]);

        return response()->json($this->formato(DB::table('fisioterapeuta_ausencias')->find($id)));
    }

    private function formato(object $a): array
    {
        return [
            'id' => $a->id, 'fisioterapeutaId' => $a->fisioterapeuta_id, 'tipoAusenciaId' => $a->tipo_ausencia_id,
            'inicio' => Tiempo::iso($a->inicio), 'fin' => Tiempo::iso($a->fin), 'motivo' => $a->motivo, 'estado' => $a->estado,
        ];
    }
}
