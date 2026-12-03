<?php

use App\Http\Controllers\Api\V1\AuthController;
use App\Http\Controllers\Api\V1\NotificacionController;
use App\Http\Controllers\Api\V1\ReporteController;
use Illuminate\Support\Facades\Route;

/*
| API de FisioAgenda — prefijo /api/v1 (bootstrap/app.php).
| Contrato: Vault-Fisiokinesis/03 Diseño/API REST.md
| Roles: ADMIN, RECEPCION, FISIOTERAPEUTA, PACIENTE  (middleware "rol:")
*/

Route::get('/ping', fn () => response()->json([
    'app' => config('app.name'),
    'status' => 'ok',
    'time' => now()->toIso8601ZuluString(),
]));

// ---------- M01 · Autenticación (público) ----------
Route::prefix('auth')->group(function () {
    Route::post('/login', [AuthController::class, 'login'])->middleware('throttle:20,1');
    Route::post('/registro', [AuthController::class, 'registro'])->middleware('throttle:10,1');
    Route::post('/refresh', [AuthController::class, 'refresh']);
    Route::post('/forgot-password', [AuthController::class, 'olvideContrasena'])->middleware('throttle:5,1');
    Route::post('/reset-password', [AuthController::class, 'restablecerContrasena'])->middleware('throttle:10,1');
});

// ---------- Rutas autenticadas (solo tokens de ACCESO) ----------
Route::middleware(['auth:sanctum', 'abilities:access'])->group(function () {
    Route::post('/auth/logout', [AuthController::class, 'logout']);
    Route::get('/me', [AuthController::class, 'me']);

    // Campana de notificaciones (todos los roles) y comprobantes PDF
    Route::get('/notificaciones', [NotificacionController::class, 'index']);
    Route::post('/notificaciones/leer-todas', [NotificacionController::class, 'leerTodas']);
    Route::post('/notificaciones/{id}/leer', [NotificacionController::class, 'leer']);
    Route::get('/comprobantes/{orden}', [ReporteController::class, 'comprobante'])->whereNumber('orden');

    require __DIR__.'/api_clinica.php';
    require __DIR__.'/api_portal.php';
});
