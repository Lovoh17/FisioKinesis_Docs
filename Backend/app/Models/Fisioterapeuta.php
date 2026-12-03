<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Fisioterapeuta extends Model
{
    protected $table = 'fisioterapeutas';

    public $timestamps = false;

    protected $guarded = ['id'];

    protected function casts(): array
    {
        return ['atiende_domicilio' => 'boolean', 'acepta_reserva_online' => 'boolean', 'activo' => 'boolean'];
    }

    public function persona(): BelongsTo
    {
        return $this->belongsTo(Persona::class);
    }

    public function especialidades(): BelongsToMany
    {
        return $this->belongsToMany(Especialidad::class, 'fisioterapeuta_especialidad');
    }

    public function servicios(): BelongsToMany
    {
        return $this->belongsToMany(Servicio::class, 'fisioterapeuta_servicio');
    }

    public function horarios(): HasMany
    {
        return $this->hasMany(HorarioLaboral::class);
    }
}
