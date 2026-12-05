<?php

namespace Database\Seeders;

use App\Models\Rol;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;

/**
 * Datos de DEMOSTRACIÓN para desarrollo local (personas ficticias).
 * Contraseña de todas las cuentas: variable SEED_PASSWORD del .env
 * (si no existe, se usa el valor por defecto indicado en el README del Backend).
 */
class DemoSeeder extends Seeder
{
    private string $password;

    public function run(): void
    {
        // QA F-02: el acceso rápido del login usa "password"; vacío o sin definir = "password" también
        $this->password = Hash::make(env('SEED_PASSWORD') ?: 'password');
        $hoy = '2026-01-01';   // vigencia fija en el pasado: los horarios aplican sin importar la zona horaria

        // ---------- Personal de la clínica ----------
        $this->usuario('Administrador', 'Demo', 'admin@fisioagenda.test', [Rol::ADMIN]);
        $this->usuario('Recepción', 'Demo', 'recepcion@fisioagenda.test', [Rol::RECEPCION]);

        // Los jueves trabajan los tres (QA D-05: antes solo Carlos y la agenda se veía vacía).
        // [nombres, apellidos, email, roles, especialidades, servicios, recargo, domicilio, color, horario]
        $fisios = [
            ['Ana', 'Pérez Demo', 'ana@fisioagenda.test', [Rol::FISIOTERAPEUTA, Rol::ADMIN],
                ['Deportiva', 'Neurológica'], [1, 2, 3, 4, 5], 50.00, false, '#2E7D32',
                ['bloques' => [[1, '07:00:00', '17:00:00'], [2, '07:00:00', '17:00:00'], [3, '07:00:00', '17:00:00'], [4, '07:00:00', '12:00:00'], [5, '07:00:00', '17:00:00'], [6, '08:00:00', '12:00:00']],
                    'descanso' => ['12:00:00', '13:00:00']]],
            ['Carlos', 'Méndez Demo', 'carlos@fisioagenda.test', [Rol::FISIOTERAPEUTA],
                ['Traumatológica / musculoesquelética'], [1, 2, 4, 5], 35.00, false, '#1565C0',
                ['bloques' => [[1, '09:00:00', '18:00:00'], [2, '09:00:00', '18:00:00'], [3, '09:00:00', '18:00:00'], [4, '09:00:00', '18:00:00'], [5, '09:00:00', '18:00:00']],
                    'descanso' => ['13:00:00', '14:00:00']]],
            ['Sofía', 'Ramírez Demo', 'sofia@fisioagenda.test', [Rol::FISIOTERAPEUTA],
                ['Geriátrica', 'Pediátrica / neurodesarrollo'], [1, 2, 6], 0.00, true, '#AD1457',
                ['bloques' => [[1, '07:00:00', '15:00:00'], [2, '07:00:00', '15:00:00'], [3, '07:00:00', '15:00:00'], [4, '07:00:00', '15:00:00'], [5, '07:00:00', '15:00:00']],
                    'descanso' => ['11:30:00', '12:00:00']]],
        ];

        foreach ($fisios as [$nom, $ape, $email, $roles, $esps, $servs, $recargo, $domicilio, $color, $horario]) {
            [$personaId] = $this->usuario($nom, $ape, $email, $roles);

            $fisioId = DB::table('fisioterapeutas')->insertGetId([
                'persona_id' => $personaId,
                'titulo' => 'Lic.',
                'biografia' => "Fisioterapeuta de demostración ({$esps[0]}).",
                'atiende_domicilio' => $domicilio,
                'acepta_reserva_online' => true,
                'color_agenda' => $color,
                'activo' => true,
            ]);

            foreach ($esps as $esp) {
                DB::table('fisioterapeuta_especialidad')->insert([
                    'fisioterapeuta_id' => $fisioId,
                    'especialidad_id' => DB::table('especialidades')->where('nombre', $esp)->value('id'),
                ]);
            }
            foreach ($servs as $servicioId) {
                DB::table('fisioterapeuta_servicio')->insert(['fisioterapeuta_id' => $fisioId, 'servicio_id' => $servicioId]);
            }

            DB::table('tarifas_eleccion_fisio')->insert([
                'fisioterapeuta_id' => $fisioId, 'monto' => $recargo, 'vigente_desde' => '2026-01-01',
            ]);

            foreach ($horario['bloques'] as [$dia, $ini, $fin]) {
                $hlId = DB::table('horarios_laborales')->insertGetId([
                    'fisioterapeuta_id' => $fisioId, 'dia_semana' => $dia,
                    'hora_inicio' => $ini, 'hora_fin' => $fin, 'vigente_desde' => $hoy,
                ]);
                [$dIni, $dFin] = $horario['descanso'];
                if ($dIni > $ini && $dFin < $fin) {   // solo si el descanso cae dentro del bloque
                    DB::table('descansos')->insert([
                        'horario_laboral_id' => $hlId, 'hora_inicio' => $dIni, 'hora_fin' => $dFin, 'descripcion' => 'Almuerzo',
                    ]);
                }
            }
        }

        // ---------- Paciente con cuenta en el portal ----------
        [$personaId, $usuarioId] = $this->usuario('María', 'Ruiz Demo', 'paciente@fisioagenda.test', [Rol::PACIENTE]);

        DB::table('persona_contactos')->insert([
            ['persona_id' => $personaId, 'tipo' => 'MOVIL', 'valor' => '5555-0001', 'es_whatsapp' => true, 'es_principal' => true],
            ['persona_id' => $personaId, 'tipo' => 'EMAIL', 'valor' => 'paciente@fisioagenda.test', 'es_whatsapp' => false, 'es_principal' => true],
        ]);

        $pacienteId = DB::table('pacientes')->insertGetId([
            'persona_id' => $personaId,
            'codigo_expediente' => 'FK-000001',
            'origen' => 'PORTAL',
            'diagnostico_referencia' => 'Lumbalgia mecánica (demo)',
            'activo' => true,
            'created_at' => now(), 'updated_at' => now(),
        ]);

        DB::table('paciente_condiciones')->insert([
            'paciente_id' => $pacienteId, 'tipo' => 'ALERGIA', 'descripcion' => 'Ninguna conocida',
            'registrado_por' => $usuarioId,
        ]);

        foreach (['PRIVACIDAD', 'TERMINOS_PORTAL'] as $tipo) {
            DB::table('consentimientos')->insert(['paciente_id' => $pacienteId, 'tipo' => $tipo, 'version' => '1.0']);
        }

        DB::table('direcciones')->insert([
            'persona_id' => $personaId, 'alias' => 'Casa', 'linea1' => '12 calle 5-40, apto 3B (demo)',
            'zona' => 10, 'municipio_id' => DB::table('municipios')->where('nombre', 'Guatemala')->value('id'),
            'es_principal' => true,
        ]);
    }

    /** Crea persona + usuario + roles. Devuelve [persona_id, usuario_id]. */
    private function usuario(string $nombres, string $apellidos, string $email, array $roles): array
    {
        $personaId = DB::table('personas')->insertGetId([
            'nombres' => $nombres, 'apellidos' => $apellidos, 'created_at' => now(), 'updated_at' => now(),
        ]);

        $usuarioId = DB::table('usuarios')->insertGetId([
            'persona_id' => $personaId,
            'email' => $email,
            'password_hash' => $this->password,
            'email_verificado_at' => now(),
            'activo' => true,
            'created_at' => now(), 'updated_at' => now(),
        ]);

        foreach ($roles as $rol) {
            DB::table('usuario_rol')->insert(['usuario_id' => $usuarioId, 'rol' => $rol]);
        }

        return [$personaId, $usuarioId];
    }
}
