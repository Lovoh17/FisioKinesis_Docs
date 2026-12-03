<?php

namespace App\Services;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;

/** RF-36 · Bitácora de quién creó, cambió o consultó qué (tabla `auditoria`). */
class AuditoriaService
{
    /** Campos que nunca se guardan en la bitácora. */
    private const OCULTOS = ['password_hash', 'password', 'token', 'cvv', 'numero'];

    public function registrar(string $accion, string $entidad, ?int $entidadId, ?array $antes = null, ?array $despues = null, ?int $usuarioId = null): void
    {
        $req = request();
        DB::table('auditoria')->insert([
            'usuario_id' => $usuarioId ?? $req?->user()?->id,
            'accion' => $accion,
            'entidad' => $entidad,
            'entidad_id' => $entidadId,
            'datos_antes' => $antes ? json_encode($this->limpiar($antes), JSON_UNESCAPED_UNICODE) : null,
            'datos_despues' => $despues ? json_encode($this->limpiar($despues), JSON_UNESCAPED_UNICODE) : null,
            'ip' => $req?->ip(),
            'user_agent' => $req ? Str::limit((string) $req->userAgent(), 250, '') : null,
        ]);
    }

    private function limpiar(array $datos): array
    {
        return collect($datos)->except(self::OCULTOS)
            ->map(fn ($v) => is_scalar($v) || $v === null ? $v : json_decode(json_encode($v), true))
            ->all();
    }
}
