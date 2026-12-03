<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\HasOne;
use Illuminate\Database\Eloquent\SoftDeletes;

/** Supertipo con los datos personales de pacientes, fisioterapeutas y usuarios. */
class Persona extends Model
{
    use SoftDeletes;

    protected $table = 'personas';

    protected $fillable = [
        'nombres', 'apellidos', 'tipo_documento', 'numero_documento', 'fecha_nacimiento', 'sexo',
    ];

    protected function casts(): array
    {
        return ['fecha_nacimiento' => 'date'];
    }

    public function getNombreCompletoAttribute(): string
    {
        return "{$this->nombres} {$this->apellidos}";
    }

    public function usuario(): HasOne
    {
        return $this->hasOne(Usuario::class);
    }

    public function contactos(): HasMany
    {
        return $this->hasMany(PersonaContacto::class);
    }
}
