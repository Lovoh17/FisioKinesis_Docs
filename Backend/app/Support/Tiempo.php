<?php

namespace App\Support;

use Carbon\CarbonImmutable;
use Carbon\CarbonInterface;

/**
 * Conversión de fechas: la BD guarda UTC (ADR-005) y la clínica vive en America/Guatemala.
 */
final class Tiempo
{
    public const ZONA = 'America/Guatemala';

    public const DB = 'Y-m-d H:i:s';

    /** Interpreta un ISO-8601 (o cualquier fecha) y lo devuelve en UTC. */
    public static function utc(string|CarbonInterface $valor): CarbonImmutable
    {
        return CarbonImmutable::parse($valor)->utc();
    }

    public static function local(CarbonInterface $utc): CarbonImmutable
    {
        return CarbonImmutable::instance($utc)->setTimezone(self::ZONA);
    }

    public static function ahora(): CarbonImmutable
    {
        return CarbonImmutable::now('UTC');
    }

    /** Inicio y fin (UTC) de un día local. */
    public static function rangoDia(string $fechaLocal): array
    {
        $ini = CarbonImmutable::parse($fechaLocal, self::ZONA)->startOfDay();

        return [$ini->utc(), $ini->addDay()->utc()];
    }

    /** Fecha local de hoy (Y-m-d). */
    public static function hoyLocal(): string
    {
        return self::ahora()->setTimezone(self::ZONA)->toDateString();
    }

    public static function db(CarbonInterface $c): string
    {
        return CarbonImmutable::instance($c)->utc()->format(self::DB);
    }

    /** Salida para la API: ISO-8601 en UTC con Z. */
    public static function iso(?string $db): ?string
    {
        return $db === null ? null : CarbonImmutable::parse($db, 'UTC')->format('Y-m-d\TH:i:s\Z');
    }

    /** Normaliza "7:00", "07:00" o "07:00:00" a "07:00:00". */
    public static function hora(string $h): string
    {
        $p = explode(':', $h);

        return sprintf('%02d:%02d:%02d', (int) $p[0], (int) ($p[1] ?? 0), (int) ($p[2] ?? 0));
    }
}
