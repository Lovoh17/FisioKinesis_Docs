<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Controllers\Controller;
use App\Support\Tiempo;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Notifications\DatabaseNotification;

/** Campana de notificaciones de la app (cualquier rol). Las nuevas llegan en tiempo real por Reverb. */
class NotificacionController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        $u = $request->user();
        $lista = $u->notifications()
            ->when($request->boolean('soloNoLeidas'), fn ($q) => $q->whereNull('read_at'))
            ->limit(min(100, max(1, $request->integer('limite', 30))))->get();

        return response()->json([
            'noLeidas' => $u->unreadNotifications()->count(),
            'data' => $lista->map(fn (DatabaseNotification $n) => $this->formato($n)),
            'canal' => 'private-App.Models.Usuario.'.$u->id,
            // Conexión WebSocket a Reverb (la llave es pública; el host es el mismo de la API)
            'tiempoReal' => [
                'key' => config('broadcasting.connections.reverb.key'),
                'puerto' => (int) env('REVERB_SERVER_PORT', 8080),
                'esquema' => 'ws',
                'evento' => 'aviso.cita',
            ],
        ]);
    }

    public function leer(Request $request, string $id): JsonResponse
    {
        $n = $request->user()->notifications()->whereKey($id)->firstOrFail();
        $n->markAsRead();

        return response()->json($this->formato($n->fresh()));
    }

    public function leerTodas(Request $request): JsonResponse
    {
        $request->user()->unreadNotifications->markAsRead();

        return response()->json(['ok' => true, 'noLeidas' => 0]);
    }

    private function formato(DatabaseNotification $n): array
    {
        return $n->data + [
            'id' => $n->id,
            'leida' => $n->read_at !== null,
            'fecha' => Tiempo::iso($n->created_at?->utc()->format(Tiempo::DB)),
        ];
    }
}
