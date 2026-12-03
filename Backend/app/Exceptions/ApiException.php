<?php

namespace App\Exceptions;

use Illuminate\Http\JsonResponse;
use RuntimeException;

/**
 * Error de negocio con el formato estándar de la API:
 * { "error": { "code": "...", "message": "...", "details": {...} } }
 */
class ApiException extends RuntimeException
{
    public function __construct(
        public readonly string $codigo,
        string $mensaje,
        public readonly int $status = 422,
        public readonly array $detalles = [],
    ) {
        parent::__construct($mensaje);
    }

    public static function conflicto(string $codigo, string $mensaje, array $detalles = []): self
    {
        return new self($codigo, $mensaje, 409, $detalles);
    }

    public static function regla(string $codigo, string $mensaje, array $detalles = []): self
    {
        return new self($codigo, $mensaje, 422, $detalles);
    }

    public static function prohibido(string $mensaje = 'No tiene permiso para esta acción.'): self
    {
        return new self('PROHIBIDO', $mensaje, 403);
    }

    public function render(): JsonResponse
    {
        return self::respuesta($this->codigo, $this->getMessage(), $this->status, $this->detalles);
    }

    public static function respuesta(string $codigo, string $mensaje, int $status, array $detalles = []): JsonResponse
    {
        $error = ['code' => $codigo, 'message' => $mensaje];
        if ($detalles) {
            $error['details'] = $detalles;
        }

        return response()->json(['error' => $error], $status);
    }
}
