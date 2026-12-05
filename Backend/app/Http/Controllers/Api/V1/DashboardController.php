<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Controllers\Controller;
use App\Models\Rol;
use App\Services\DashboardService;
use App\Support\Tiempo;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

/** M03 · Dashboard por rol (RF-51). */
class DashboardController extends Controller
{
    public function __construct(private DashboardService $dashboard) {}

    public function resumen(Request $request): JsonResponse
    {
        $d = $request->validate([
            'fecha' => ['nullable', 'date_format:Y-m-d'],
            'fisioterapeutaId' => ['nullable', 'integer', 'exists:fisioterapeutas,id'],
        ]);
        $u = $request->user();

        // Admin/recepción: toda la clínica (o un fisio si lo filtran). Fisio: solo lo suyo.
        $fisioId = $u->esPersonalClinica() ? ($d['fisioterapeutaId'] ?? null) : $u->fisioterapeuta?->id;

        return response()->json($this->dashboard->resumen(
            $d['fecha'] ?? Tiempo::hoyLocal(),
            $fisioId,
            verFinanzas: $u->tieneRol(Rol::ADMIN, Rol::RECEPCION),
            miFisioId: $u->fisioterapeuta?->id,
        ));
    }
}
