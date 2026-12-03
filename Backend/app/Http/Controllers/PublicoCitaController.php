<?php

namespace App\Http\Controllers;

use App\Exceptions\ApiException;
use App\Services\CitaService;
use App\Services\NotificacionService;
use App\Support\CitaInfo;
use App\Support\Tiempo;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\View\View;

/**
 * RF-31 · Confirmar o cancelar una cita desde el enlace del correo, sin iniciar sesión.
 * GET muestra la página (los lectores de correo abren enlaces solos: GET no cambia nada);
 * el cambio se hace con el botón (POST).
 */
class PublicoCitaController extends Controller
{
    public function __construct(private CitaService $citas, private NotificacionService $avisos) {}

    public function ver(string $token): View
    {
        [$t, $c, $error] = $this->resolver($token);

        return view('publico.cita', ['token' => $token, 'accion' => $t?->accion, 'cita' => $c, 'error' => $error, 'hecho' => null]);
    }

    public function ejecutar(Request $request, string $token): View
    {
        [$t, $c, $error] = $this->resolver($token);
        $hecho = null;

        if (! $error) {
            try {
                DB::transaction(function () use ($t) {
                    if ($t->accion === 'CONFIRMAR') {
                        $estado = DB::table('citas')->where('id', $t->cita_id)->value('estado');
                        if ($estado === 'PROGRAMADA') {
                            $this->citas->transicionar($t->cita_id, 'CONFIRMADA', null, 'Confirmada por el paciente desde el correo');
                            $this->avisos->citaConfirmadaPorPaciente($t->cita_id);
                        }
                    } else {
                        $motivo = DB::table('motivos_cancelacion')->where('nombre', 'Otro')->value('id');
                        $this->citas->cancelar($t->cita_id, $motivo, 'PACIENTE', 'Cancelada desde el enlace del correo', null);
                    }
                    DB::table('cita_tokens')->where('cita_id', $t->cita_id)->whereNull('usado_at')
                        ->update(['usado_at' => Tiempo::db(Tiempo::ahora())]);
                });
                $hecho = $t->accion === 'CONFIRMAR' ? 'confirmada' : 'cancelada';
                $c = CitaInfo::de($t->cita_id);
            } catch (ApiException $e) {
                $error = $e->getMessage();
            }
        }

        return view('publico.cita', ['token' => $token, 'accion' => $t?->accion, 'cita' => $c, 'error' => $error, 'hecho' => $hecho]);
    }

    /** @return array{0: ?object, 1: ?array, 2: ?string} */
    private function resolver(string $token): array
    {
        $t = DB::table('cita_tokens')->where('token', $token)->first();
        if (! $t) {
            return [null, null, 'El enlace no es válido.'];
        }
        $c = CitaInfo::de($t->cita_id);
        if ($t->usado_at) {
            return [$t, $c, 'Este enlace ya se utilizó.'];
        }
        if ($t->expira_en <= Tiempo::db(Tiempo::ahora())) {
            return [$t, $c, 'El enlace venció: la cita ya pasó.'];
        }
        if (! in_array($c['estado'] ?? '', NotificacionService::ACTIVAS, true)) {
            return [$t, $c, 'La cita ya no está activa.'];
        }

        return [$t, $c, null];
    }
}
