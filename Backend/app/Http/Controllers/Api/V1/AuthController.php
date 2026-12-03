<?php

namespace App\Http\Controllers\Api\V1;

use App\Exceptions\ApiException;
use App\Http\Controllers\Controller;
use App\Models\Usuario;
use App\Services\PersonaService;
use App\Services\TokenService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Password;
use Illuminate\Support\Str;
use Laravel\Sanctum\PersonalAccessToken;

/** M01 · Autenticación (RF-01, RF-37, RNF-04, RNF-07, ADR-006). */
class AuthController extends Controller
{
    private const MAX_INTENTOS = 5;

    private const BLOQUEO_MIN = 15;

    public function __construct(private TokenService $tokens, private PersonaService $personas) {}

    public function login(Request $request): JsonResponse
    {
        $d = $request->validate([
            'email' => ['required', 'email'],
            'password' => ['required', 'string'],
        ]);

        $usuario = Usuario::where('email', Str::lower($d['email']))->first();

        if ($usuario?->bloqueado_hasta?->isFuture()) {
            throw new ApiException('CUENTA_BLOQUEADA', 'Demasiados intentos. Intente de nuevo más tarde.', 423,
                ['bloqueadoHasta' => $usuario->bloqueado_hasta->utc()->toIso8601ZuluString()]);
        }

        if (! $usuario || ! Hash::check($d['password'], $usuario->password_hash)) {
            if ($usuario) {
                $intentos = $usuario->intentos_fallidos + 1;
                $usuario->forceFill([
                    'intentos_fallidos' => $intentos >= self::MAX_INTENTOS ? 0 : $intentos,
                    'bloqueado_hasta' => $intentos >= self::MAX_INTENTOS ? now()->addMinutes(self::BLOQUEO_MIN) : null,
                ])->save();
                $this->auditar($usuario->id, 'LOGIN_FAIL', $request);
            }
            throw new ApiException('CREDENCIALES_INVALIDAS', 'Correo o contraseña incorrectos.', 401);
        }

        if (! $usuario->activo) {
            throw new ApiException('CUENTA_INACTIVA', 'La cuenta está desactivada.', 403);
        }

        $usuario->forceFill(['intentos_fallidos' => 0, 'bloqueado_hasta' => null, 'ultimo_login_at' => now()])->save();
        $this->auditar($usuario->id, 'LOGIN', $request);

        return response()->json($this->tokens->emitir($usuario));
    }

    public function registro(Request $request): JsonResponse
    {
        $d = $request->validate([
            'nombres' => ['required', 'string', 'max:80'],
            'apellidos' => ['required', 'string', 'max:80'],
            'email' => ['required', 'email', 'max:120', 'unique:usuarios,email'],
            'password' => ['required', 'string', 'min:8', 'confirmed'],
            'telefono' => ['required', 'string', 'max:20'],
            'fechaNacimiento' => ['nullable', 'date', 'before:today'],
            'sexo' => ['nullable', 'in:F,M,X'],
            'aceptaPrivacidad' => ['accepted'],
            'aceptaTerminos' => ['accepted'],
        ]);

        $usuario = $this->personas->registrarPaciente([
            'nombres' => $d['nombres'], 'apellidos' => $d['apellidos'], 'email' => $d['email'],
            'password' => $d['password'], 'telefono' => $d['telefono'],
            'fecha_nacimiento' => $d['fechaNacimiento'] ?? null, 'sexo' => $d['sexo'] ?? null,
        ], $request->ip());

        return response()->json($this->tokens->emitir($usuario), 201);
    }

    /** RF-03 · Siempre responde lo mismo, exista o no el correo (no revela cuentas). */
    public function olvideContrasena(Request $request): JsonResponse
    {
        $d = $request->validate(['email' => ['required', 'email']]);
        try {
            Password::sendResetLink(['email' => Str::lower($d['email'])]);
        } catch (\Throwable $e) {
            report($e);   // si el correo falla, igual no se revela nada
        }

        return response()->json(['ok' => true, 'mensaje' => __('passwords.sent')]);
    }

    public function restablecerContrasena(Request $request): JsonResponse
    {
        $d = $request->validate([
            'email' => ['required', 'email'],
            'token' => ['required', 'string'],
            'password' => ['required', 'string', 'min:8', 'confirmed'],
        ]);

        $estado = Password::reset(
            ['email' => Str::lower($d['email']), 'token' => $d['token'], 'password' => $d['password'], 'password_confirmation' => $request->input('password_confirmation')],
            function (Usuario $usuario, string $password) {
                $usuario->forceFill(['password_hash' => $password, 'intentos_fallidos' => 0, 'bloqueado_hasta' => null])->save();
                $usuario->tokens()->delete();   // cierra todas las sesiones abiertas
                DB::table('auditoria')->insert(['usuario_id' => $usuario->id, 'accion' => 'UPDATE', 'entidad' => 'usuarios', 'entidad_id' => $usuario->id,
                    'datos_despues' => json_encode(['evento' => 'contraseña restablecida'])]);
            }
        );

        if ($estado !== Password::PASSWORD_RESET) {
            throw new ApiException('TOKEN_INVALIDO', __('passwords.token'), 422);
        }

        return response()->json(['ok' => true, 'mensaje' => __('passwords.reset')]);
    }

    public function refresh(Request $request): JsonResponse
    {
        $d = $request->validate(['refreshToken' => ['required', 'string']]);

        $token = PersonalAccessToken::findToken($d['refreshToken']);
        if (! $token || ! $token->can('refresh') || $token->expires_at?->isPast() || ! $token->tokenable?->activo) {
            throw new ApiException('TOKEN_INVALIDO', 'El token de refresco no es válido o venció.', 401);
        }

        $usuario = $token->tokenable;
        $token->delete();   // rotación: cada refresh token se usa una sola vez

        return response()->json($this->tokens->emitir($usuario));
    }

    public function logout(Request $request): JsonResponse
    {
        $usuario = $request->user();
        $usuario->currentAccessToken()?->delete();
        $usuario->tokens()->where('name', 'refresh')->delete();
        $this->auditar($usuario->id, 'LOGOUT', $request);

        return response()->json(['ok' => true]);
    }

    public function me(Request $request): JsonResponse
    {
        return response()->json($request->user()->resumen());
    }

    private function auditar(int $usuarioId, string $accion, Request $request): void
    {
        DB::table('auditoria')->insert([
            'usuario_id' => $usuarioId, 'accion' => $accion, 'entidad' => 'usuarios', 'entidad_id' => $usuarioId,
            'ip' => $request->ip(), 'user_agent' => Str::limit((string) $request->userAgent(), 250, ''),
        ]);
    }
}
