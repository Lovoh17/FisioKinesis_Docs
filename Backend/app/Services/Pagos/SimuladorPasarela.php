<?php

namespace App\Services\Pagos;

use App\Exceptions\ApiException;
use App\Support\Tiempo;
use Illuminate\Support\Str;

/**
 * Pasarela SIMULADA (RN-18). No mueve dinero. Valida formato y responde según tarjetas de prueba:
 *   4242 4242 4242 4242 / 5555 5555 5555 4444 → aprobada (00)
 *   4000 0000 0000 0002 → rechazada (05) · 4000 0000 0000 9995 → fondos insuficientes (51)
 *   4000 0000 0000 0069 → tarjeta vencida (54) · cualquier otra válida → aprobada
 */
class SimuladorPasarela implements PasarelaPagoInterface
{
    private const RESPUESTAS = [
        '4000000000000002' => ['05', 'Transacción rechazada por el banco emisor.'],
        '4000000000009995' => ['51', 'Fondos insuficientes.'],
        '4000000000000069' => ['54', 'Tarjeta vencida.'],
    ];

    public function autorizar(float $monto, string $numero, int $mes, int $anio, string $cvv, string $titular): array
    {
        $num = preg_replace('/\D/', '', $numero);
        $marca = $this->marca($num);

        $errores = [];
        if (strlen($num) < 13 || strlen($num) > 19 || ! $this->luhn($num)) {
            $errores['numero'] = ['El número de tarjeta no es válido.'];
        }
        $finMes = \Carbon\CarbonImmutable::create($anio < 100 ? 2000 + $anio : $anio, max(1, min(12, $mes)), 1, 0, 0, 0, Tiempo::ZONA)->endOfMonth();
        if ($mes < 1 || $mes > 12 || $finMes->isPast()) {
            $errores['vencimiento'] = ['La fecha de vencimiento no es válida.'];
        }
        $largoCvv = $marca === 'AMEX' ? 4 : 3;
        if (! preg_match('/^\d{'.$largoCvv.'}$/', $cvv)) {
            $errores['cvv'] = ["El CVV debe tener {$largoCvv} dígitos."];
        }
        if (trim($titular) === '') {
            $errores['titular'] = ['Indique el titular.'];
        }
        if ($errores) {
            throw new ApiException('TARJETA_INVALIDA', 'Revise los datos de la tarjeta.', 422, $errores);
        }

        [$codigo, $mensaje] = self::RESPUESTAS[$num] ?? ['00', 'Transacción aprobada (simulada).'];

        return [
            'resultado' => $codigo === '00' ? 'APROBADA' : 'RECHAZADA',
            'codigo' => $codigo,
            'mensaje' => $mensaje,
            'autorizacion' => $codigo === '00' ? Str::upper(Str::random(6)) : null,
            'marca' => $marca,
            'ultimos4' => substr($num, -4),
        ];
    }

    private function luhn(string $num): bool
    {
        $suma = 0;
        $doble = false;
        for ($i = strlen($num) - 1; $i >= 0; $i--) {
            $d = (int) $num[$i];
            if ($doble && ($d *= 2) > 9) {
                $d -= 9;
            }
            $suma += $d;
            $doble = ! $doble;
        }

        return $suma % 10 === 0;
    }

    private function marca(string $num): string
    {
        return match (true) {
            str_starts_with($num, '4') => 'VISA',
            (bool) preg_match('/^(5[1-5]|2(2[2-9]|[3-6]\d|7[01]|720))/', $num) => 'MASTERCARD',
            (bool) preg_match('/^3[47]/', $num) => 'AMEX',
            default => 'OTRA',
        };
    }
}
