<?php

namespace App\Services;

use App\Support\Tiempo;
use Illuminate\Support\Collection;
use Illuminate\Support\Facades\DB;

/**
 * Precios y recargos vigentes en una fecha LOCAL (Guatemala).
 * Se calcula en PHP y no con las vistas v_*_vigente, porque esas usan la fecha UTC del motor.
 */
class TarifaService
{
    public static function precio(int $servicioId, string $modalidad, ?string $fechaLocal = null): ?float
    {
        $v = self::vigentes(DB::table('servicio_precios')->where(['servicio_id' => $servicioId, 'modalidad' => $modalidad]), $fechaLocal)
            ->orderByDesc('vigente_desde')->value('precio');

        return $v === null ? null : round((float) $v, 2);
    }

    /** precio por modalidad de cada servicio: [servicio_id => [modalidad => precio]] */
    public static function preciosPorServicio(?string $fechaLocal = null): Collection
    {
        return self::vigentes(DB::table('servicio_precios'), $fechaLocal)->orderBy('vigente_desde')->get()
            ->groupBy('servicio_id')
            ->map(fn ($g) => $g->mapWithKeys(fn ($p) => [$p->modalidad => round((float) $p->precio, 2)]));
    }

    public static function recargo(int $fisioId, ?string $fechaLocal = null): float
    {
        $v = self::vigentes(DB::table('tarifas_eleccion_fisio')->where('fisioterapeuta_id', $fisioId), $fechaLocal)
            ->orderByDesc('vigente_desde')->value('monto');

        return round((float) ($v ?? 0), 2);
    }

    private static function vigentes($query, ?string $fechaLocal)
    {
        $f = $fechaLocal ?? Tiempo::hoyLocal();

        return $query->where('vigente_desde', '<=', $f)
            ->where(fn ($q) => $q->whereNull('vigente_hasta')->orWhere('vigente_hasta', '>=', $f));
    }
}
