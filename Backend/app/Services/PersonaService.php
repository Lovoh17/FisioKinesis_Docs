<?php

namespace App\Services;

use App\Models\Paciente;
use App\Models\Persona;
use App\Models\Rol;
use App\Models\Usuario;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;

/** Alta de personas, usuarios y pacientes (respeta el supertipo `personas`). */
class PersonaService
{
    public function crearPersona(array $d): Persona
    {
        $persona = Persona::create([
            'nombres' => $d['nombres'],
            'apellidos' => $d['apellidos'],
            'tipo_documento' => $d['tipo_documento'] ?? null,
            'numero_documento' => $d['numero_documento'] ?? null,
            'fecha_nacimiento' => $d['fecha_nacimiento'] ?? null,
            'sexo' => $d['sexo'] ?? null,
        ]);

        if (! empty($d['telefono'])) {
            DB::table('persona_contactos')->insert([
                'persona_id' => $persona->id, 'tipo' => 'MOVIL', 'valor' => $d['telefono'],
                'es_whatsapp' => (bool) ($d['es_whatsapp'] ?? true), 'es_principal' => true,
            ]);
        }
        if (! empty($d['email_contacto'])) {
            DB::table('persona_contactos')->insert([
                'persona_id' => $persona->id, 'tipo' => 'EMAIL', 'valor' => $d['email_contacto'],
                'es_whatsapp' => false, 'es_principal' => true,
            ]);
        }

        return $persona;
    }

    public function crearUsuario(Persona $persona, string $email, string $password, array $roles): Usuario
    {
        $usuario = Usuario::create([
            'persona_id' => $persona->id,
            'email' => Str::lower($email),
            'password_hash' => $password,          // el cast "hashed" lo cifra
            'activo' => true,
        ]);
        foreach (array_unique($roles) as $rol) {
            DB::table('usuario_rol')->insert(['usuario_id' => $usuario->id, 'rol' => $rol]);
        }

        return $usuario;
    }

    public function crearPaciente(Persona $persona, string $origen, array $d = []): Paciente
    {
        $paciente = Paciente::create([
            'persona_id' => $persona->id,
            'codigo_expediente' => 'T'.Str::upper(Str::random(9)),
            'origen' => $origen,
            'medico_referente' => $d['medico_referente'] ?? null,
            'diagnostico_referencia' => $d['diagnostico_referencia'] ?? null,
            'observaciones' => $d['observaciones'] ?? null,
            'activo' => true,
        ]);
        $paciente->update(['codigo_expediente' => sprintf('FK-%06d', $paciente->id)]);

        return $paciente;
    }

    /** Registro desde el portal: persona + usuario PACIENTE + paciente + consentimientos (RF-37, RF-61). */
    public function registrarPaciente(array $d, ?string $ip): Usuario
    {
        return DB::transaction(function () use ($d, $ip) {
            $persona = $this->crearPersona($d + ['email_contacto' => $d['email']]);
            $usuario = $this->crearUsuario($persona, $d['email'], $d['password'], [Rol::PACIENTE]);
            $paciente = $this->crearPaciente($persona, 'PORTAL');

            foreach (['PRIVACIDAD', 'TERMINOS_PORTAL'] as $tipo) {
                DB::table('consentimientos')->insert([
                    'paciente_id' => $paciente->id, 'tipo' => $tipo, 'version' => '1.0', 'ip' => $ip,
                ]);
            }

            return $usuario;
        });
    }
}
