<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

/**
 * Carga los catálogos desde database/sql/seed.sql (fuente única, compatible
 * con SQLite y MySQL). Se quita la línea `USE ...;`, que SQLite no entiende.
 */
class CatalogosSeeder extends Seeder
{
    public function run(): void
    {
        $sql = file_get_contents(database_path('sql/seed.sql'));
        $sql = preg_replace('/^\s*USE\s+\w+\s*;\s*$/mi', '', $sql);

        DB::unprepared($sql);
    }
}
