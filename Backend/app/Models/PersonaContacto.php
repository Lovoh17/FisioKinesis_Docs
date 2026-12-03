<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class PersonaContacto extends Model
{
    protected $table = 'persona_contactos';

    public $timestamps = false;

    protected $fillable = ['persona_id', 'tipo', 'valor', 'es_whatsapp', 'es_principal'];

    protected function casts(): array
    {
        return ['es_whatsapp' => 'boolean', 'es_principal' => 'boolean'];
    }

    public function persona(): BelongsTo
    {
        return $this->belongsTo(Persona::class);
    }
}
