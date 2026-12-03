<?php

namespace App\Services;

use App\Models\Rol;
use App\Models\Usuario;
use App\Notifications\AvisoCita;
use App\Support\CitaInfo;
use App\Support\Tiempo;
use Carbon\CarbonImmutable;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Notification;
use Illuminate\Support\Facades\URL;
use Illuminate\Support\Str;
use Throwable;

/**
 * M13 · Decide a quién avisar y por qué canal (RF-29, RF-30, RF-31, RN-11).
 * - Paciente: correo + campana/tiempo real si tiene cuenta en el portal.
 * - Fisioterapeuta: campana/tiempo real cuando le asignan, mueven o cancelan una cita.
 * - Recepción y admin: campana/tiempo real con las reservas y cancelaciones del portal.
 * Todo se envía DESPUÉS de confirmar la transacción y nunca rompe la operación principal.
 */
class NotificacionService
{
    public const ACTIVAS = ['PROGRAMADA', 'CONFIRMADA'];

    // ---------------- Eventos de la agenda ----------------

    public function citaCreada(int $citaId): void
    {
        $this->despues(function () use ($citaId) {
            $c = CitaInfo::de($citaId);
            if (! $c || $c['estado'] === 'PENDIENTE_PAGO') {
                return;   // las reservas por pagar se avisan cuando se aprueba el pago
            }
            $this->alPaciente($c, AvisoCita::CITA_CREADA);
            $this->alFisio($c, AvisoCita::CITA_ASIGNADA);
            if ($c['canal'] === 'PORTAL') {
                $this->aRecepcion($c, AvisoCita::RESERVA_PORTAL);
            }
            $this->programarRecordatorios($citaId);
        });
    }

    public function citaReprogramada(int $nuevaId, int $origenId): void
    {
        $this->cancelarRecordatorios($origenId);
        $this->despues(function () use ($nuevaId) {
            $c = CitaInfo::de($nuevaId);
            $this->alPaciente($c, AvisoCita::CITA_REPROGRAMADA);
            $this->alFisio($c, AvisoCita::CITA_REPROGRAMADA);
            $this->programarRecordatorios($nuevaId);
        });
    }

    public function citaCancelada(int $citaId, string $canceladoPor): void
    {
        $this->cancelarRecordatorios($citaId);
        $this->despues(function () use ($citaId, $canceladoPor) {
            $c = CitaInfo::de($citaId);
            $this->alPaciente($c, AvisoCita::CITA_CANCELADA);
            $this->alFisio($c, AvisoCita::CITA_CANCELADA);
            if ($canceladoPor === 'PACIENTE') {
                $this->aRecepcion($c, AvisoCita::CITA_CANCELADA);
            }
        });
    }

    public function citaConfirmadaPorPaciente(int $citaId): void
    {
        $this->despues(function () use ($citaId) {
            $c = CitaInfo::de($citaId);
            $this->alFisio($c, AvisoCita::CITA_CONFIRMADA);
            $this->aRecepcion($c, AvisoCita::CITA_CONFIRMADA);
        });
    }

    /** Pago aprobado (portal o caja). Si la cita estaba retenida, ahora sí se avisa como creada. */
    public function pagoAprobado(int $citaId, int $pagoId, bool $eraRetencion): void
    {
        $this->despues(function () use ($citaId, $pagoId, $eraRetencion) {
            $c = CitaInfo::de($citaId);
            if (! $c) {
                return;
            }
            if ($eraRetencion) {
                $this->alFisio($c, AvisoCita::CITA_ASIGNADA);
                $this->aRecepcion($c, AvisoCita::RESERVA_PORTAL);
                $this->programarRecordatorios($citaId);
            }
            $pago = DB::table('pagos')->find($pagoId);
            $tx = DB::table('transacciones_simuladas')->where('pago_id', $pagoId)->where('resultado', 'APROBADA')->first();
            $this->alPaciente($c, AvisoCita::PAGO_APROBADO, [
                'monto' => (float) $pago->monto,
                'ultimos4' => $tx?->ultimos4,
                'autorizacion' => $tx?->codigo_autorizacion,
                'simulado' => (bool) $tx,
                'comprobante' => URL::temporarySignedRoute('comprobante.pdf', now()->addDays(30), ['orden' => $pago->orden_id]),
            ]);
        });
    }

    // ---------------- Recordatorios (RN-11) ----------------

    /** Programa recordatorios por correo 24 h y 2 h antes, dentro de 07:00–20:00 (hora local). */
    public function programarRecordatorios(int $citaId): void
    {
        $cita = DB::table('citas')->find($citaId);
        if (! $cita || ! in_array($cita->estado, self::ACTIVAS, true)) {
            return;
        }
        $personaId = DB::table('pacientes')->where('id', $cita->paciente_id)->value('persona_id');
        $inicio = CarbonImmutable::parse($cita->inicio, 'UTC');

        foreach (['RECORDATORIO_24H' => 24, 'RECORDATORIO_2H' => 2] as $tipo => $horas) {
            $cuando = $this->dentroDeVentana($inicio->subHours($horas));
            if ($cuando <= Tiempo::ahora() || $cuando >= $inicio) {
                continue;
            }
            $existe = DB::table('notificaciones')->where(['cita_id' => $citaId, 'tipo' => $tipo, 'estado' => 'PENDIENTE'])->exists();
            if (! $existe) {
                DB::table('notificaciones')->insert([
                    'persona_id' => $personaId, 'cita_id' => $citaId, 'tipo' => $tipo, 'canal' => 'EMAIL',
                    'programado_para' => Tiempo::db($cuando), 'estado' => 'PENDIENTE',
                ]);
            }
        }
    }

    public function cancelarRecordatorios(int $citaId): void
    {
        DB::table('notificaciones')->where('cita_id', $citaId)->where('estado', 'PENDIENTE')
            ->whereIn('tipo', ['RECORDATORIO_24H', 'RECORDATORIO_2H'])->update(['estado' => 'CANCELADO']);
    }

    /** Envía los recordatorios vencidos. Lo llama el scheduler cada minuto. */
    public function enviarPendientes(): array
    {
        $resultado = ['enviados' => 0, 'fallidos' => 0, 'cancelados' => 0];
        $pendientes = DB::table('notificaciones')->where('estado', 'PENDIENTE')
            ->where('programado_para', '<=', Tiempo::db(Tiempo::ahora()))->orderBy('programado_para')->limit(50)->get();

        foreach ($pendientes as $n) {
            $cita = DB::table('citas')->find($n->cita_id);
            if (! $cita || ! in_array($cita->estado, self::ACTIVAS, true)) {
                DB::table('notificaciones')->where('id', $n->id)->update(['estado' => 'CANCELADO']);
                $resultado['cancelados']++;

                continue;
            }
            try {
                $c = CitaInfo::de($cita->id);
                $correo = CitaInfo::correoPaciente($c['pacientePersonaId']);
                if (! $correo) {
                    throw new \RuntimeException('El paciente no tiene correo registrado.');
                }
                $local = Tiempo::local($c['inicioUtc']);
                $cuando = $local->isSameDay(Tiempo::local(Tiempo::ahora())) ? 'hoy' : 'mañana';
                if ($local->diffInDays(Tiempo::local(Tiempo::ahora()), true) >= 2) {
                    $cuando = 'el '.mb_strtolower($c['fecha']);
                }
                $extra = ['cuando' => $cuando] + $this->enlacesPublicos($cita->id, $c['inicioUtc']);
                if (! $this->enviar($c['pacientePersonaId'], $correo, new AvisoCita(AvisoCita::RECORDATORIO, $c, ['mail', 'database', 'broadcast'], $extra))) {
                    throw new \RuntimeException('No se pudo enviar el correo (revise la configuración de correo).');
                }

                DB::table('notificaciones')->where('id', $n->id)->update(['estado' => 'ENVIADO', 'enviado_at' => Tiempo::db(Tiempo::ahora()), 'intentos' => $n->intentos + 1, 'error' => null]);
                $resultado['enviados']++;
            } catch (Throwable $e) {
                $intentos = $n->intentos + 1;
                DB::table('notificaciones')->where('id', $n->id)->update([
                    'estado' => $intentos >= 3 ? 'FALLIDO' : 'PENDIENTE',
                    'intentos' => $intentos,
                    'programado_para' => Tiempo::db(Tiempo::ahora()->addMinutes(10)),
                    'error' => Str::limit($e->getMessage(), 490),
                ]);
                $resultado['fallidos']++;
            }
        }

        return $resultado;
    }

    /** Enlaces de un solo uso para confirmar o cancelar sin iniciar sesión (RF-31). */
    public function enlacesPublicos(int $citaId, CarbonImmutable $inicio): array
    {
        $out = [];
        foreach (['CONFIRMAR' => 'confirmar', 'CANCELAR' => 'cancelar'] as $accion => $clave) {
            $token = DB::table('cita_tokens')->where(['cita_id' => $citaId, 'accion' => $accion])->whereNull('usado_at')
                ->where('expira_en', '>', Tiempo::db(Tiempo::ahora()))->value('token');
            if (! $token) {
                $token = Str::random(43);
                DB::table('cita_tokens')->insert([
                    'token' => $token, 'cita_id' => $citaId, 'accion' => $accion, 'expira_en' => Tiempo::db($inicio),
                ]);
            }
            $out[$clave] = rtrim(config('app.url'), '/')."/c/{$token}";
        }

        return $out;
    }

    // ---------------- Destinatarios ----------------

    private function alPaciente(?array $c, string $tipo, array $extra = []): void
    {
        if (! $c) {
            return;
        }
        $correo = CitaInfo::correoPaciente($c['pacientePersonaId']);
        $this->enviar($c['pacientePersonaId'], $correo, new AvisoCita($tipo, $c, ['mail', 'database', 'broadcast'], $extra), registrarTipo: $tipo);
    }

    private function alFisio(?array $c, string $tipo): void
    {
        if (! $c) {
            return;
        }
        $usuario = Usuario::where('persona_id', $c['fisioPersonaId'])->where('activo', true)->first();
        if ($usuario) {
            $this->seguro(fn () => $usuario->notify(new AvisoCita($tipo, $c, ['database', 'broadcast'])));
        }
    }

    private function aRecepcion(?array $c, string $tipo): void
    {
        if (! $c) {
            return;
        }
        $staff = Usuario::where('activo', true)
            ->whereHas('roles', fn ($q) => $q->whereIn('codigo', [Rol::RECEPCION, Rol::ADMIN]))
            ->where('persona_id', '<>', $c['fisioPersonaId'])   // el fisio ya recibió su propio aviso
            ->get();
        foreach ($staff as $u) {
            $this->seguro(fn () => $u->notify(new AvisoCita($tipo, $c, ['database', 'broadcast'])));
        }
    }

    /** Correo a la cuenta del portal (con campana) o, si no tiene cuenta, solo al correo de contacto. */
    private function enviar(int $personaId, ?string $correo, AvisoCita $aviso, ?string $registrarTipo = null): bool
    {
        $usuario = Usuario::where('persona_id', $personaId)->where('activo', true)->first();
        $ok = $this->seguro(function () use ($usuario, $correo, $aviso) {
            if ($usuario) {
                $usuario->notify($aviso);
            } elseif ($correo) {
                Notification::route('mail', $correo)->notify($aviso);
            }
        });

        // Bitácora de correos inmediatos en `notificaciones` (los recordatorios se registran aparte)
        $mapa = [
            AvisoCita::CITA_CREADA => 'CITA_CREADA', AvisoCita::CITA_REPROGRAMADA => 'CITA_CAMBIADA',
            AvisoCita::CITA_CANCELADA => 'CITA_CANCELADA', AvisoCita::PAGO_APROBADO => 'PAGO_APROBADO',
        ];
        if ($registrarTipo && isset($mapa[$registrarTipo]) && ($usuario || $correo)) {
            DB::table('notificaciones')->insert([
                'persona_id' => $personaId, 'cita_id' => $aviso->cita['id'] ?? null, 'tipo' => $mapa[$registrarTipo],
                'canal' => 'EMAIL', 'programado_para' => Tiempo::db(Tiempo::ahora()),
                'estado' => $ok ? 'ENVIADO' : 'FALLIDO', 'intentos' => 1,
                'enviado_at' => $ok ? Tiempo::db(Tiempo::ahora()) : null,
            ]);
        }

        return $ok && ($usuario || $correo);
    }

    /** RN-11: fuera de 07:00–20:00 se adelanta a las 19:30 del día (o del día anterior). */
    private function dentroDeVentana(CarbonImmutable $utc): CarbonImmutable
    {
        $local = Tiempo::local($utc);
        if ($local->hour < 7) {
            return $local->subDay()->setTime(19, 30)->utc();
        }
        if ($local->hour >= 20) {
            return $local->setTime(19, 30)->utc();
        }

        return $utc;
    }

    /** Ejecuta al confirmar la transacción actual (o de inmediato si no hay transacción). */
    private function despues(callable $fn): void
    {
        DB::afterCommit(fn () => $this->seguro($fn));
    }

    private function seguro(callable $fn): bool
    {
        try {
            $fn();

            return true;
        } catch (Throwable $e) {
            Log::warning('Notificación no enviada: '.$e->getMessage());

            return false;
        }
    }
}
