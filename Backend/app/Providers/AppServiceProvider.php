<?php

namespace App\Providers;

use Illuminate\Database\Events\ConnectionEstablished;
use Illuminate\Support\Facades\Event;
use Illuminate\Support\ServiceProvider;
use Illuminate\Support\Str;

class AppServiceProvider extends ServiceProvider
{
    public function register(): void
    {
        // Pasarela de pago: simulada (RN-18). Para una real, cambiar solo esta línea.
        $this->app->bind(\App\Services\Pagos\PasarelaPagoInterface::class, \App\Services\Pagos\SimuladorPasarela::class);
    }

    public function boot(): void
    {
        // SQLite: función sin_acentos() para búsquedas que ignoren tildes y mayúsculas
        // ("perez" encuentra "Pérez"). En MySQL lo hace la colación utf8mb4_0900_ai_ci.
        Event::listen(ConnectionEstablished::class, function (ConnectionEstablished $e) {
            if ($e->connection->getDriverName() !== 'sqlite') {
                return;
            }
            $pdo = $e->connection->getPdo();
            $fn = fn (?string $v) => $v === null ? null : Str::lower(Str::ascii($v));
            method_exists($pdo, 'createFunction')
                ? $pdo->createFunction('sin_acentos', $fn, 1)
                : @$pdo->sqliteCreateFunction('sin_acentos', $fn, 1);
        });
    }
}
