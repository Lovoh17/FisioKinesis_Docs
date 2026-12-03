<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class PacienteCondicion extends Model
{
    protected $table = 'paciente_condiciones';

    public const UPDATED_AT = null;

    protected $guarded = ['id'];

    protected function casts(): array
    {
        return ['activo' => 'boolean', 'fecha' => 'date'];
    }
}
