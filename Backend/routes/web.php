<?php

use App\Http\Controllers\DocumentoController;
use App\Http\Controllers\PublicoCitaController;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return view('welcome');
});

// RF-31 · Confirmar / cancelar desde el enlace del correo (sin sesión, enlace de un solo uso)
Route::get('/c/{token}', [PublicoCitaController::class, 'ver'])->name('cita.publica');
Route::post('/c/{token}', [PublicoCitaController::class, 'ejecutar'])->middleware('throttle:20,1');

// Descargas firmadas (enlace temporal; se abren directo en el navegador sin token Bearer)
Route::middleware('signed')->group(function () {
    Route::get('/documentos/comprobante/{orden}', [DocumentoController::class, 'comprobante'])->name('comprobante.pdf');
    Route::get('/documentos/reporte/{tipo}', [DocumentoController::class, 'reporte'])->name('reporte.exportar')
        ->whereIn('tipo', ['ocupacion', 'inasistencias', 'ingresos']);
});
