<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

/** Catálogo de roles con clave natural (ADMIN, RECEPCION, FISIOTERAPEUTA, PACIENTE). */
class Rol extends Model
{
    public const ADMIN = 'ADMIN';
    public const RECEPCION = 'RECEPCION';
    public const FISIOTERAPEUTA = 'FISIOTERAPEUTA';
    public const PACIENTE = 'PACIENTE';

    protected $table = 'roles';

    protected $primaryKey = 'codigo';

    protected $keyType = 'string';

    public $incrementing = false;

    public $timestamps = false;

    protected $fillable = ['codigo', 'nombre'];
}
