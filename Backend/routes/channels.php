<?php

use App\Models\Usuario;
use Illuminate\Support\Facades\Broadcast;

/*
| Canales privados de notificaciones en tiempo real (Laravel Reverb).
| Cada usuario solo puede escuchar su propio canal.
| La autorización usa el token Sanctum: POST /api/v1/broadcasting/auth
*/
Broadcast::channel('App.Models.Usuario.{id}', function (Usuario $usuario, int $id) {
    return $usuario->id === $id;
});
