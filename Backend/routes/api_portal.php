<?php

// Rutas del portal del paciente (rol PACIENTE). Se cargan dentro del grupo autenticado.

use App\Http\Controllers\Api\V1\PortalController;
use Illuminate\Support\Facades\Route;

Route::middleware('rol:PACIENTE')->prefix('portal')->group(function () {
    Route::get('/servicios', [PortalController::class, 'servicios']);
    Route::get('/fisioterapeutas', [PortalController::class, 'fisioterapeutas']);
    Route::get('/disponibilidad', [PortalController::class, 'disponibilidad']);
    Route::post('/reservas', [PortalController::class, 'reservar'])->middleware('throttle:20,1');
    Route::post('/ordenes/{id}/pagar', [PortalController::class, 'pagar'])->whereNumber('id')->middleware('throttle:10,1');
    Route::get('/ordenes', [PortalController::class, 'misOrdenes']);
    Route::get('/citas', [PortalController::class, 'misCitas']);
    Route::post('/citas/{id}/cancelar', [PortalController::class, 'cancelar'])->whereNumber('id');
    Route::post('/citas/{id}/reprogramar', [PortalController::class, 'reprogramar'])->whereNumber('id');
});
