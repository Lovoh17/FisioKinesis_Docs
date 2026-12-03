<?php

use App\Services\NotificacionService;
use App\Services\ReservaPortalService;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\Schedule;

// RN-15: libera las reservas en línea cuyo tiempo para pagar venció.
Artisan::command('citas:expirar-retenciones', function (ReservaPortalService $portal) {
    $n = $portal->expirarRetenciones();
    $this->info("Retenciones expiradas: {$n}");
})->purpose('Pasa a EXPIRADA las citas PENDIENTE_PAGO vencidas y libera su horario');

// RF-29 / RN-11: envía los recordatorios por correo (24 h y 2 h antes) que ya vencieron.
Artisan::command('notificaciones:enviar', function (NotificacionService $avisos) {
    $r = $avisos->enviarPendientes();
    $this->info("Recordatorios enviados: {$r['enviados']} · fallidos: {$r['fallidos']} · cancelados: {$r['cancelados']}");
})->purpose('Envía los recordatorios de cita pendientes');

// Ejecutar en el servidor: php artisan schedule:work (desarrollo) o cron con schedule:run.
Schedule::command('citas:expirar-retenciones')->everyMinute()->withoutOverlapping();
Schedule::command('notificaciones:enviar')->everyMinute()->withoutOverlapping();
