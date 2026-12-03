<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;
use Illuminate\Database\Eloquent\Relations\HasOne;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;

/**
 * Credenciales de acceso. Los datos personales viven en `personas`
 * y los roles en `usuario_rol` (N:M).
 */
class Usuario extends Authenticatable
{
    use HasApiTokens, Notifiable;

    protected $table = 'usuarios';

    /** La contraseña se guarda en `password_hash` (no en `password`). */
    protected $authPasswordName = 'password_hash';

    /** API sin sesiones "recordarme": no hay columna remember_token. */
    protected $rememberTokenName = '';

    protected $fillable = ['persona_id', 'email', 'password_hash', 'activo'];

    protected $hidden = ['password_hash'];

    protected function casts(): array
    {
        return [
            'password_hash' => 'hashed',
            'activo' => 'boolean',
            'email_verificado_at' => 'datetime',
            'bloqueado_hasta' => 'datetime',
            'ultimo_login_at' => 'datetime',
        ];
    }

    /** RF-03: el enlace de restablecimiento abre la app Flutter, no una vista web de Laravel. */
    public function sendPasswordResetNotification($token): void
    {
        $this->notify(new \App\Notifications\RestablecerContrasena($token));
    }

    public function persona(): BelongsTo
    {
        return $this->belongsTo(Persona::class);
    }

    public function roles(): BelongsToMany
    {
        return $this->belongsToMany(Rol::class, 'usuario_rol', 'usuario_id', 'rol', 'id', 'codigo')
            ->withPivot('asignado_at');
    }

    public function tieneRol(string ...$codigos): bool
    {
        return $this->roles->pluck('codigo')->intersect($codigos)->isNotEmpty();
    }

    /** Perfil de fisioterapeuta (misma persona), si lo tiene. */
    public function fisioterapeuta(): HasOne
    {
        return $this->hasOne(Fisioterapeuta::class, 'persona_id', 'persona_id');
    }

    /** Perfil de paciente (misma persona), si lo tiene. */
    public function paciente(): HasOne
    {
        return $this->hasOne(Paciente::class, 'persona_id', 'persona_id');
    }

    /** Admin o recepción: ve toda la agenda de la clínica. */
    public function esPersonalClinica(): bool
    {
        return $this->tieneRol(Rol::ADMIN, Rol::RECEPCION);
    }

    public function resumen(): array
    {
        $this->loadMissing('persona', 'roles');

        return [
            'id' => $this->id,
            'email' => $this->email,
            'nombre' => $this->persona->nombre_completo,
            'roles' => $this->roles->pluck('codigo')->values(),
            'fisioterapeutaId' => $this->fisioterapeuta?->id,
            'pacienteId' => $this->paciente?->id,
        ];
    }
}
