<?php

namespace App\Http\Middleware;

use App\Exceptions\ApiException;
use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

/** Uso: ->middleware('rol:ADMIN,RECEPCION') — pasa si el usuario tiene alguno de los roles. */
class RequireRole
{
    public function handle(Request $request, Closure $next, string ...$roles): Response
    {
        $usuario = $request->user();
        if (! $usuario || ! $usuario->tieneRol(...$roles)) {
            throw ApiException::prohibido();
        }

        return $next($request);
    }
}
