<?php

namespace App\Notifications;

use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

/** RF-03 · Correo con el enlace para restablecer la contraseña (abre la app Flutter). */
class RestablecerContrasena extends Notification
{
    public function __construct(public string $token) {}

    public function via(object $notifiable): array
    {
        return ['mail'];
    }

    public function toMail(object $notifiable): MailMessage
    {
        $url = rtrim(config('app.frontend_url'), '/').'/#/restablecer?'.http_build_query([
            'token' => $this->token,
            'email' => $notifiable->getEmailForPasswordReset(),
        ]);
        $minutos = config('auth.passwords.users.expire', 60);

        return (new MailMessage)
            ->subject('Restablecer contraseña · Fisiokinesis')
            ->greeting('Hola')
            ->line('Recibimos una solicitud para restablecer la contraseña de su cuenta de FisioAgenda.')
            ->action('Crear una contraseña nueva', $url)
            ->line("El enlace vence en {$minutos} minutos.")
            ->line('Si usted no lo solicitó, puede ignorar este correo: su contraseña no cambiará.')
            ->salutation("Saludos,\nClínica Fisiokinesis");
    }
}
