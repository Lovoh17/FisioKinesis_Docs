<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        $this->call([
            CatalogosSeeder::class,   // catálogos, estados, precios de ejemplo, feriados (database/sql/seed.sql)
            DemoSeeder::class,        // usuarios, fisioterapeutas con horarios y un paciente de prueba
        ]);

        // Agenda de demostración (pacientes, citas, notas y pagos). Las pruebas automáticas
        // necesitan una BD sin citas, así que aquí no se carga.
        if (! app()->environment('testing')) {
            $this->call(CitasDemoSeeder::class);
        }
    }
}
