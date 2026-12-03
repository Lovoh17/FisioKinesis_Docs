<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Descanso extends Model
{
    protected $table = 'descansos';

    public $timestamps = false;

    protected $guarded = ['id'];
}
