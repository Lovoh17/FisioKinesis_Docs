<?php

// Rutas de la app de la clínica (ADMIN, RECEPCION, FISIOTERAPEUTA). Se cargan dentro del grupo autenticado.

use App\Http\Controllers\Api\V1\AgendaController;
use App\Http\Controllers\Api\V1\AtencionController;
use App\Http\Controllers\Api\V1\AusenciaController;
use App\Http\Controllers\Api\V1\CatalogoController;
use App\Http\Controllers\Api\V1\CitaController;
use App\Http\Controllers\Api\V1\DashboardController;
use App\Http\Controllers\Api\V1\FisioterapeutaController;
use App\Http\Controllers\Api\V1\OrdenController;
use App\Http\Controllers\Api\V1\PacienteController;
use App\Http\Controllers\Api\V1\ReporteController;
use App\Http\Controllers\Api\V1\UsuarioController;
use Illuminate\Support\Facades\Route;

$clinica = 'rol:ADMIN,RECEPCION,FISIOTERAPEUTA';
$personal = 'rol:ADMIN,RECEPCION';

// ---------- M02 · Usuarios ----------
Route::middleware('rol:ADMIN')->group(function () {
    Route::get('/usuarios', [UsuarioController::class, 'index']);
    Route::post('/usuarios', [UsuarioController::class, 'store']);
    Route::patch('/usuarios/{usuario}', [UsuarioController::class, 'update']);
});

// ---------- M12 · Catálogos ----------
Route::get('/catalogos', [CatalogoController::class, 'index']);   // también lo usa el portal
Route::get('/feriados', [CatalogoController::class, 'feriados']);
Route::middleware('rol:ADMIN')->group(function () {
    Route::post('/servicios/{servicio}/precios', [CatalogoController::class, 'storePrecio']);
    Route::post('/feriados', [CatalogoController::class, 'storeFeriado']);
    Route::get('/catalogos/gestion', [CatalogoController::class, 'gestion']);
    Route::post('/catalogos/{tipo}', [CatalogoController::class, 'storeItem'])->whereIn('tipo', ['consultorios', 'especialidades', 'tecnicas', 'metodos-pago']);
    Route::patch('/catalogos/{tipo}/{id}', [CatalogoController::class, 'updateItem'])->whereIn('tipo', ['consultorios', 'especialidades', 'tecnicas', 'metodos-pago']);
    Route::delete('/feriados/{fecha}', [CatalogoController::class, 'destroyFeriado']);
});

// ---------- M05 · Fisioterapeutas, horarios, ausencias ----------
Route::middleware($clinica)->group(function () use ($personal) {
    Route::get('/fisioterapeutas', [FisioterapeutaController::class, 'index']);
    Route::get('/fisioterapeutas/{fisioterapeuta}', [FisioterapeutaController::class, 'show']);
    Route::get('/fisioterapeutas/{fisioterapeuta}/horarios', [FisioterapeutaController::class, 'horarios']);
    Route::put('/fisioterapeutas/{fisioterapeuta}/horarios', [FisioterapeutaController::class, 'actualizarHorarios'])->middleware($personal);
    Route::post('/fisioterapeutas/{fisioterapeuta}/tarifas-eleccion', [FisioterapeutaController::class, 'storeTarifa'])->middleware('rol:ADMIN');

    Route::get('/ausencias', [AusenciaController::class, 'index']);
    Route::post('/ausencias', [AusenciaController::class, 'store']);
    Route::post('/ausencias/{id}/{accion}', [AusenciaController::class, 'resolver'])->whereIn('accion', ['aprobar', 'rechazar']);
});

// ---------- M06 · Pacientes ----------
Route::middleware($clinica)->group(function () use ($personal) {
    Route::get('/pacientes', [PacienteController::class, 'index']);
    Route::post('/pacientes', [PacienteController::class, 'store'])->middleware($personal);
    Route::get('/pacientes/{id}', [PacienteController::class, 'show'])->whereNumber('id');
    Route::post('/pacientes/{id}/condiciones', [PacienteController::class, 'storeCondicion'])->whereNumber('id');
});

// ---------- M04 · Agenda y citas ----------
Route::middleware($clinica)->group(function () use ($personal) {
    Route::get('/disponibilidad', [AgendaController::class, 'disponibilidad']);
    Route::get('/calendario', [AgendaController::class, 'calendario']);

    Route::get('/citas', [CitaController::class, 'index']);
    Route::get('/citas/{id}', [CitaController::class, 'show'])->whereNumber('id');
    Route::post('/citas/{id}/check-in', [CitaController::class, 'checkIn'])->whereNumber('id');
    Route::middleware($personal)->group(function () {
        Route::post('/citas', [CitaController::class, 'store']);
        Route::post('/citas/recurrentes', [CitaController::class, 'storeRecurrentes']);
        Route::post('/citas/{id}/reprogramar', [CitaController::class, 'reprogramar'])->whereNumber('id');
        Route::post('/citas/{id}/cancelar', [CitaController::class, 'cancelar'])->whereNumber('id');
        Route::post('/citas/{id}/confirmar', [CitaController::class, 'confirmar'])->whereNumber('id');
        Route::post('/citas/{id}/no-show', [CitaController::class, 'noShow'])->whereNumber('id');
    });
});

// ---------- M08 · Caja ----------
Route::middleware($personal)->group(function () {
    Route::get('/ordenes', [OrdenController::class, 'index']);
    Route::get('/ordenes/{id}', [OrdenController::class, 'show'])->whereNumber('id');
    Route::post('/ordenes/{id}/pagos', [OrdenController::class, 'pagar'])->whereNumber('id');
});

// ---------- M07 · Atención clínica ----------
Route::middleware($clinica)->group(function () {
    Route::post('/citas/{id}/iniciar', [AtencionController::class, 'iniciar'])->whereNumber('id');
    Route::post('/citas/{id}/finalizar', [AtencionController::class, 'finalizar'])->whereNumber('id');
    Route::get('/citas/{id}/nota', [AtencionController::class, 'verNota'])->whereNumber('id');
    Route::put('/citas/{id}/nota', [AtencionController::class, 'editarNota'])->whereNumber('id');
    Route::post('/citas/{id}/nota/adendum', [AtencionController::class, 'adendum'])->whereNumber('id');
    Route::post('/pacientes/{id}/planes', [AtencionController::class, 'crearPlan'])->whereNumber('id');
    Route::get('/planes/{id}', [AtencionController::class, 'verPlan'])->whereNumber('id');
    Route::post('/planes/{id}/cerrar', [AtencionController::class, 'cerrarPlan'])->whereNumber('id');
});

// ---------- M03 · Dashboard ----------
Route::get('/dashboard/resumen', [DashboardController::class, 'resumen'])->middleware($clinica);

// ---------- M11 · Reportes y M14 · Auditoría ----------
Route::middleware($personal)->group(function () {
    Route::get('/reportes/{tipo}', [ReporteController::class, 'ver'])->whereIn('tipo', ['ocupacion', 'inasistencias', 'ingresos']);
    Route::get('/reportes/{tipo}/enlace', [ReporteController::class, 'enlace'])->whereIn('tipo', ['ocupacion', 'inasistencias', 'ingresos']);
});
Route::get('/auditoria', [ReporteController::class, 'auditoria'])->middleware('rol:ADMIN');
