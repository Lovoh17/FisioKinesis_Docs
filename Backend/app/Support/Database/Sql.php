<?php

namespace App\Support\Database;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use InvalidArgumentException;

/**
 * Utilidades de esquema que Blueprint no trae y que deben funcionar
 * igual en SQLite (desarrollo actual) y en MySQL (si se migra después).
 */
final class Sql
{
    /**
     * Agrega una restricción CHECK a una tabla ya creada.
     *
     * - SQLite no permite ALTER TABLE ... ADD CONSTRAINT, así que se emulan
     *   con triggers BEFORE INSERT / BEFORE UPDATE que abortan con RAISE.
     *   La semántica es la misma que CHECK: si la expresión da NULL, pasa.
     * - MySQL 8.0.16+ / MariaDB: CHECK nativo.
     *
     * La expresión se escribe con los nombres de columna "a secas"; para
     * SQLite se les antepone NEW. automáticamente (fuera de literales).
     *
     * @param  string|array{sqlite?:string, mysql?:string}  $expression
     */
    public static function check(string $table, string $name, string|array $expression): void
    {
        $driver = DB::getDriverName();
        $expr = is_array($expression)
            ? ($expression[$driver] ?? $expression['mysql'] ?? throw new InvalidArgumentException("Sin expresión para {$driver}"))
            : $expression;

        if ($driver === 'sqlite') {
            $cond = self::prefixColumns($table, $expr, 'NEW.');
            $msg = str_replace("'", "''", "CHECK {$name} falló en {$table}");
            foreach (['INSERT' => 'ins', 'UPDATE' => 'upd'] as $event => $suffix) {
                DB::unprepared(
                    "CREATE TRIGGER {$name}_{$suffix} BEFORE {$event} ON {$table} FOR EACH ROW ".
                    "WHEN NOT ({$cond}) BEGIN SELECT RAISE(ABORT, '{$msg}'); END;"
                );
            }

            return;
        }

        DB::statement("ALTER TABLE {$table} ADD CONSTRAINT {$name} CHECK ({$expr})");
    }

    /** Expresión para una columna generada, según el motor. */
    public static function expr(array $byDriver): string
    {
        $driver = DB::getDriverName();

        return $byDriver[$driver] ?? $byDriver['mysql'];
    }

    public static function isSqlite(): bool
    {
        return DB::getDriverName() === 'sqlite';
    }

    /** Antepone un prefijo a cada nombre de columna, sin tocar los literales '...'. */
    private static function prefixColumns(string $table, string $expr, string $prefix): string
    {
        $columns = Schema::getColumnListing($table);
        usort($columns, fn ($a, $b) => strlen($b) <=> strlen($a));
        $pattern = '/(?<![\w.])('.implode('|', array_map(fn ($c) => preg_quote($c, '/'), $columns)).')(?!\w)/';

        $parts = preg_split("/('(?:[^']|'')*')/", $expr, -1, PREG_SPLIT_DELIM_CAPTURE);
        foreach ($parts as $i => $part) {
            if ($i % 2 === 0) {
                $parts[$i] = preg_replace($pattern, $prefix.'$1', $part);
            }
        }

        return implode('', $parts);
    }
}
