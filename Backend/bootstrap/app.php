<?php

use App\Exceptions\ApiException;
use App\Http\Middleware\RequireRole;
use Illuminate\Auth\Access\AuthorizationException;
use Illuminate\Auth\AuthenticationException;
use Illuminate\Database\Eloquent\ModelNotFoundException;
use Illuminate\Foundation\Application;
use Illuminate\Foundation\Configuration\Exceptions;
use Illuminate\Foundation\Configuration\Middleware;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;
use Laravel\Sanctum\Exceptions\MissingAbilityException;
use Laravel\Sanctum\Http\Middleware\CheckAbilities;
use Symfony\Component\HttpKernel\Exception\AccessDeniedHttpException;
use Symfony\Component\HttpKernel\Exception\NotFoundHttpException;

return Application::configure(basePath: dirname(__DIR__))
    ->withRouting(
        web: __DIR__.'/../routes/web.php',
        api: __DIR__.'/../routes/api.php',
        commands: __DIR__.'/../routes/console.php',
        health: '/up',
        apiPrefix: 'api/v1',
    )
    // Autorización de canales privados con el token Sanctum (la app no usa cookies)
    ->withBroadcasting(__DIR__.'/../routes/channels.php', ['prefix' => 'api/v1', 'middleware' => ['auth:sanctum']])
    ->withMiddleware(function (Middleware $middleware): void {
        $middleware->alias([
            'abilities' => CheckAbilities::class,
            'rol' => RequireRole::class,
        ]);
    })
    ->withExceptions(function (Exceptions $exceptions): void {
        $esApi = fn (Request $r) => $r->is('api/*') || $r->expectsJson();

        $exceptions->shouldRenderJsonWhen(fn (Request $request) => $esApi($request));

        // Formato único de errores: { error: { code, message, details } }
        $exceptions->render(function (ValidationException $e, Request $r) use ($esApi) {
            return $esApi($r) ? ApiException::respuesta('VALIDACION', 'Los datos enviados no son válidos.', 422, $e->errors()) : null;
        });
        $exceptions->render(function (AuthenticationException $e, Request $r) use ($esApi) {
            return $esApi($r) ? ApiException::respuesta('NO_AUTENTICADO', 'Inicie sesión para continuar.', 401) : null;
        });
        $exceptions->render(function (MissingAbilityException $e, Request $r) use ($esApi) {
            return $esApi($r) ? ApiException::respuesta('TOKEN_INVALIDO', 'El token no sirve para esta operación.', 401) : null;
        });
        $exceptions->render(function (AuthorizationException|AccessDeniedHttpException $e, Request $r) use ($esApi) {
            if (! $esApi($r)) {
                return null;
            }
            // Laravel envuelve MissingAbilityException (p. ej. usar el refresh token como acceso)
            if ($e instanceof MissingAbilityException || $e->getPrevious() instanceof MissingAbilityException) {
                return ApiException::respuesta('TOKEN_INVALIDO', 'El token no sirve para esta operación.', 401);
            }

            return ApiException::respuesta('PROHIBIDO', 'No tiene permiso para esta acción.', 403);
        });
        $exceptions->render(function (ModelNotFoundException|NotFoundHttpException $e, Request $r) use ($esApi) {
            return $esApi($r) ? ApiException::respuesta('NO_ENCONTRADO', 'El recurso no existe.', 404) : null;
        });
    })->create();
