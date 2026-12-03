<?php

namespace App\Services;

use App\Models\Usuario;

/**
 * ADR-006: par de tokens Sanctum.
 *  - acceso   (habilidad "access",  15 min)  → se envía en cada petición
 *  - refresco (habilidad "refresh", 7 días)  → solo sirve para POST /auth/refresh
 */
class TokenService
{
    public const ACCESO_MIN = 15;

    public const REFRESCO_DIAS = 7;

    public function emitir(Usuario $usuario): array
    {
        $acceso = $usuario->createToken('access', ['access'], now()->addMinutes(self::ACCESO_MIN));
        $refresco = $usuario->createToken('refresh', ['refresh'], now()->addDays(self::REFRESCO_DIAS));

        return [
            'accessToken' => $acceso->plainTextToken,
            'refreshToken' => $refresco->plainTextToken,
            'tokenType' => 'Bearer',
            'expiresIn' => self::ACCESO_MIN * 60,
            'usuario' => $usuario->resumen(),
        ];
    }
}
