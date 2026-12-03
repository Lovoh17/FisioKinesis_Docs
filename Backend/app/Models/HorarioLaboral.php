<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class HorarioLaboral extends Model
{
    protected $table = 'horarios_laborales';

    public $timestamps = false;

    protected $guarded = ['id'];

    public function descansos(): HasMany
    {
        return $this->hasMany(Descanso::class, 'horario_laboral_id');
    }
}
