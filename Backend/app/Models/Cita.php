<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Cita extends Model
{
    protected $table = 'citas';

    /** bloqueo_inicio / bloqueo_fin son columnas generadas por la BD. */
    protected $guarded = ['id', 'bloqueo_inicio', 'bloqueo_fin'];

    protected function casts(): array
    {
        return ['fisio_elegido' => 'boolean'];
    }

    public function paciente(): BelongsTo
    {
        return $this->belongsTo(Paciente::class);
    }

    public function fisioterapeuta(): BelongsTo
    {
        return $this->belongsTo(Fisioterapeuta::class);
    }

    public function servicio(): BelongsTo
    {
        return $this->belongsTo(Servicio::class);
    }
}
