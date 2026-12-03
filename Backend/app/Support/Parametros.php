<?php

namespace App\Support;

use Illuminate\Support\Facades\DB;

/** Lectura de la tabla `configuracion` (parámetros de las reglas de negocio). */
final class Parametros
{
    private static array $cache = [];

    public static function get(string $clave, mixed $defecto = null): mixed
    {
        if (! array_key_exists($clave, self::$cache)) {
            self::$cache[$clave] = DB::table('configuracion')->where('clave', $clave)->value('valor');
        }

        return self::$cache[$clave] ?? $defecto;
    }

    public static function int(string $clave, int $defecto): int
    {
        return (int) self::get($clave, $defecto);
    }

    public static function bool(string $clave, bool $defecto): bool
    {
        $v = self::get($clave);

        return $v === null ? $defecto : filter_var($v, FILTER_VALIDATE_BOOLEAN);
    }

    /** Para pruebas: olvidar lo leído. */
    public static function limpiar(): void
    {
        self::$cache = [];
    }
}
