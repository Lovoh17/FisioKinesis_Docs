<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Servicio extends Model
{
    protected $table = 'servicios';

    public $timestamps = false;

    protected $guarded = ['id'];

    protected function casts(): array
    {
        return ['reservable_online' => 'boolean', 'activo' => 'boolean'];
    }
}
