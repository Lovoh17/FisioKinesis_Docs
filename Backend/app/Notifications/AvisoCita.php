<?php

namespace App\Notifications;

use App\Support\CitaInfo;
use Illuminate\Bus\Queueable;
use Illuminate\Notifications\AnonymousNotifiable;
use Illuminate\Notifications\Messages\BroadcastMessage;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

/**
 * Aviso sobre una cita o un pago (M13 · RF-29, RF-30, RF-31).
 * Canales: correo (Gmail, con respaldo en el log), base de datos (campana de la app)
 * y tiempo real (Laravel Reverb). El tiempo real se emite sin cola para no depender de un worker.
 */
class AvisoCita extends Notification
{
    use Queueable;

    public const CITA_CREADA = 'CITA_CREADA';
    public const CITA_REPROGRAMADA = 'CITA_REPROGRAMADA';
    public const CITA_CANCELADA = 'CITA_CANCELADA';
    public const CITA_CONFIRMADA = 'CITA_CONFIRMADA';
    public const CITA_ASIGNADA = 'CITA_ASIGNADA';            // al fisio
    public const RESERVA_PORTAL = 'RESERVA_PORTAL';          // a recepción
    public const PAGO_APROBADO = 'PAGO_APROBADO';
    public const RECORDATORIO = 'RECORDATORIO';

    /**
     * @param  array  $cita     salida de CitaInfo::de()
     * @param  array  $canales  subconjunto de ['mail', 'database', 'broadcast']
     * @param  array  $extra    enlaces (confirmar, cancelar, comprobante), cuando ('mañana'|'hoy'), monto…
     */
    public function __construct(
        public string $tipo,
        public array $cita,
        public array $canales = ['mail', 'database', 'broadcast'],
        public array $extra = [],
    ) {}

    public function via(object $notifiable): array
    {
        // Los destinatarios sin cuenta (solo correo) no tienen campana ni canal privado
        if ($notifiable instanceof AnonymousNotifiable) {
            return array_values(array_intersect($this->canales, ['mail']));
        }
        // Orden: primero lo persistente; el tiempo real al final (si Reverb no corre, no bloquea lo demás)
        return array_values(array_intersect(['mail', 'database', 'broadcast'], $this->canales));
    }

    public function titulo(): string
    {
        return match ($this->tipo) {
            self::CITA_CREADA => 'Cita agendada',
            self::CITA_REPROGRAMADA => 'Cita reprogramada',
            self::CITA_CANCELADA => 'Cita cancelada',
            self::CITA_CONFIRMADA => 'Cita confirmada',
            self::CITA_ASIGNADA => 'Nueva cita asignada',
            self::RESERVA_PORTAL => 'Nueva reserva desde el portal',
            self::PAGO_APROBADO => 'Pago recibido',
            self::RECORDATORIO => 'Recordatorio de cita',
            default => 'Aviso de FisioAgenda',
        };
    }

    public function mensaje(): string
    {
        $c = $this->cita;
        $cuando = "{$c['fecha']}, {$c['hora']}";

        return match ($this->tipo) {
            self::CITA_CREADA => "{$c['servicio']} con {$c['fisio']} · {$cuando}",
            self::CITA_REPROGRAMADA => "Nueva fecha: {$cuando} · {$c['servicio']}",
            self::CITA_CANCELADA => "{$c['paciente']} · {$c['servicio']} · {$cuando}",
            self::CITA_CONFIRMADA => "{$c['paciente']} confirmó su cita del {$cuando}",
            self::CITA_ASIGNADA => "{$c['paciente']} · {$c['servicio']} · {$cuando}",
            self::RESERVA_PORTAL => "{$c['paciente']} reservó {$c['servicio']} con {$c['fisio']} · {$cuando}",
            self::PAGO_APROBADO => 'Pago de '.CitaInfo::quetzales($this->extra['monto'] ?? 0)." · cita {$c['codigo']}",
            self::RECORDATORIO => "Su cita es {$this->extra['cuando']} a las {$c['hora']} · {$c['servicio']}",
            default => $cuando,
        };
    }

    public function toMail(object $notifiable): MailMessage
    {
        $c = $this->cita;
        $app = rtrim(config('app.frontend_url'), '/');
        $m = (new MailMessage)
            ->subject("{$this->titulo()} · Fisiokinesis")
            ->greeting("Hola, {$c['pacienteNombre']}");

        switch ($this->tipo) {
            case self::RECORDATORIO:
                $m->line("Le recordamos que su cita es **{$this->extra['cuando']}**.");
                break;
            case self::CITA_REPROGRAMADA:
                $m->line('Su cita fue **reprogramada**. Estos son los nuevos datos:');
                break;
            case self::CITA_CANCELADA:
                $m->line('Su cita fue **cancelada**. Si desea agendar de nuevo, puede hacerlo desde el portal o llamando a la clínica.');
                break;
            case self::PAGO_APROBADO:
                $m->line('Recibimos su pago de **'.CitaInfo::quetzales($this->extra['monto'] ?? 0).'**'
                    .(isset($this->extra['ultimos4']) ? " con tarjeta ···{$this->extra['ultimos4']}" : '')
                    .(isset($this->extra['autorizacion']) ? " (autorización {$this->extra['autorizacion']})" : '').'.');
                if (! empty($this->extra['simulado'])) {
                    $m->line('_Pago en modo demostración: no se realizó ningún cobro real._');
                }
                break;
            default:
                $m->line('Su cita quedó **agendada**. Estos son los datos:');
        }

        $m->line("**Servicio:** {$c['servicio']}")
            ->line("**Fecha:** {$c['fecha']}")
            ->line("**Hora:** {$c['hora']}")
            ->line("**Fisioterapeuta:** {$c['fisio']}")
            ->line("**Lugar:** {$c['lugar']}")
            ->line("**Código de reserva:** {$c['codigo']}");

        if ($this->tipo !== self::CITA_CANCELADA && $c['saldo'] !== null && $c['saldo'] > 0) {
            $m->line('**Saldo pendiente:** '.CitaInfo::quetzales($c['saldo']).' (puede pagarlo en línea o en la clínica)');
        }

        if ($this->tipo === self::RECORDATORIO && isset($this->extra['confirmar'])) {
            $m->action('Confirmar mi asistencia', $this->extra['confirmar'])
                ->line("¿No puede asistir? [Cancelar la cita]({$this->extra['cancelar']}). Le agradecemos avisar con al menos 24 horas de anticipación.");
        } elseif ($this->tipo === self::PAGO_APROBADO && isset($this->extra['comprobante'])) {
            $m->action('Descargar comprobante', $this->extra['comprobante']);
        } elseif ($this->tipo !== self::CITA_CANCELADA) {
            $m->action('Ver mis citas', "{$app}/#/portal/citas");
            $m->line('Puede cancelar o reprogramar sin costo hasta 24 horas antes.');
        }

        return $m->salutation("Saludos,\nClínica Fisiokinesis · Tel. 2508-7000");
    }

    /** Lo que guarda la campana de la app (tabla notifications). */
    public function toArray(object $notifiable): array
    {
        return [
            'tipo' => $this->tipo,
            'titulo' => $this->titulo(),
            'mensaje' => $this->mensaje(),
            'citaId' => $this->cita['id'] ?? null,
            'codigo' => $this->cita['codigo'] ?? null,
            'inicio' => isset($this->cita['inicioUtc']) ? $this->cita['inicioUtc']->format('Y-m-d\TH:i:s\Z') : null,
        ];
    }

    public function toBroadcast(object $notifiable): BroadcastMessage
    {
        return (new BroadcastMessage($this->toArray($notifiable) + ['leida' => false]))->onConnection('sync');
    }

    public function broadcastType(): string
    {
        return 'aviso.cita';
    }
}
