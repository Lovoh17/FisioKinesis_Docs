<?php

namespace App\Services\Pagos;

/**
 * Contrato de una pasarela de pago. Hoy solo existe el simulador;
 * una pasarela real (procesador local) implementaría esta misma interfaz.
 */
interface PasarelaPagoInterface
{
    /**
     * @return array{resultado:'APROBADA'|'RECHAZADA', codigo:string, mensaje:string,
     *               autorizacion:?string, marca:string, ultimos4:string}
     */
    public function autorizar(float $monto, string $numero, int $mes, int $anio, string $cvv, string $titular): array;
}
