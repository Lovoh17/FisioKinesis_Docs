<?php

namespace Tests\Feature;

use App\Services\TarifaService;
use Tests\TestCase;

/** M02 usuarios · M12 catálogos · M05 horarios, descansos y ausencias */
class ConfiguracionClinicaTest extends TestCase
{
    // ---------- M02 ----------
    public function test_admin_crea_un_fisioterapeuta_con_su_usuario_servicios_y_recargo(): void
    {
        $this->como('admin');

        $r = $this->postJson('/api/v1/usuarios', [
            'nombres' => 'Diego', 'apellidos' => 'López Prueba', 'email' => 'diego@fisioagenda.test',
            'password' => 'secreto123', 'roles' => ['FISIOTERAPEUTA'],
            'fisioterapeuta' => ['numeroColegiado' => 'COL-777', 'especialidades' => [3], 'servicios' => [2, 4], 'recargoEleccion' => 40],
        ]);

        $r->assertCreated()
            ->assertJsonPath('roles', ['FISIOTERAPEUTA'])
            ->assertJsonPath('fisioterapeuta.servicios', [2, 4])
            ->assertJsonPath('fisioterapeuta.recargoEleccion', 40);
        $this->assertNotNull($r->json('fisioterapeutaId'));
    }

    public function test_recepcion_no_puede_administrar_usuarios(): void
    {
        $this->como('recepcion');
        $this->getJson('/api/v1/usuarios')->assertForbidden()->assertJsonPath('error.code', 'PROHIBIDO');
    }

    public function test_desactivar_usuario_le_revoca_tokens(): void
    {
        $admin = $this->como('admin');
        $carlos = \App\Models\Usuario::where('email', 'carlos@fisioagenda.test')->first();
        $carlos->createToken('access', ['access']);

        $this->patchJson("/api/v1/usuarios/{$carlos->id}", ['activo' => false])->assertOk()->assertJsonPath('activo', false);
        $this->assertSame(0, $carlos->tokens()->count());
        unset($admin);
    }

    // ---------- M12 ----------
    public function test_catalogos_traen_precios_vigentes_por_modalidad(): void
    {
        $this->como('recepcion');
        $r = $this->getJson('/api/v1/catalogos')->assertOk();

        $sesion = collect($r->json('servicios'))->firstWhere('id', 2);
        $this->assertEquals(['CLINICA' => 250, 'DOMICILIO' => 400, 'HOSPITAL' => 450], $sesion['precios']);
        $this->assertCount(9, $r->json('estadosCita'));
    }

    public function test_nuevo_precio_cierra_el_anterior_sin_tocar_el_pasado(): void
    {
        $this->como('admin');
        $this->postJson('/api/v1/servicios/2/precios', ['modalidad' => 'CLINICA', 'precio' => 275, 'vigenteDesde' => '2027-01-01'])->assertCreated();

        $this->assertDatabaseHas('servicio_precios', ['servicio_id' => 2, 'modalidad' => 'CLINICA', 'vigente_desde' => '2026-01-01', 'vigente_hasta' => '2026-12-31']);
        $this->assertDatabaseHas('servicio_precios', ['servicio_id' => 2, 'modalidad' => 'CLINICA', 'vigente_desde' => '2027-01-01', 'vigente_hasta' => null]);
        // hoy sigue vigente el precio anterior
        $this->assertEquals(250, TarifaService::precio(2, 'CLINICA'));
        $this->assertEquals(275, TarifaService::precio(2, 'CLINICA', '2027-01-05'));
    }

    public function test_precio_en_modalidad_no_ofrecida_se_rechaza(): void
    {
        $this->como('admin');
        $this->postJson('/api/v1/servicios/3/precios', ['modalidad' => 'DOMICILIO', 'precio' => 1, 'vigenteDesde' => '2027-01-01'])
            ->assertStatus(422)->assertJsonPath('error.code', 'VALIDACION');
    }

    // ---------- M05 ----------
    public function test_horario_vigente_de_ana_incluye_almuerzo(): void
    {
        $this->como('recepcion');
        $r = $this->getJson('/api/v1/fisioterapeutas/'.$this->fisioId('ana').'/horarios')->assertOk();

        $lunes = collect($r->json('bloques'))->firstWhere('diaSemana', 1);
        $this->assertSame('07:00:00', $lunes['horaInicio']);
        $this->assertSame([['horaInicio' => '12:00:00', 'horaFin' => '13:00:00', 'descripcion' => 'Almuerzo']], $lunes['descansos']);
    }

    public function test_reemplazar_horario_con_dos_bloques_y_pausa(): void
    {
        $this->como('admin');
        $carlos = $this->fisioId('carlos');

        $r = $this->putJson("/api/v1/fisioterapeutas/{$carlos}/horarios", [
            'vigenteDesde' => '2026-12-21',
            'bloques' => [
                ['diaSemana' => 1, 'horaInicio' => '07:00', 'horaFin' => '12:00', 'descansos' => [['horaInicio' => '10:00', 'horaFin' => '10:15', 'descripcion' => 'Pausa']]],
                ['diaSemana' => 1, 'horaInicio' => '13:00', 'horaFin' => '17:00'],
                ['diaSemana' => 3, 'horaInicio' => '08:00', 'horaFin' => '16:00', 'descansos' => [['horaInicio' => '12:00', 'horaFin' => '13:00']]],
            ],
        ]);

        $r->assertOk()->assertJsonCount(3, 'bloques')->assertJsonPath('citasAfectadas', []);
        // la versión anterior queda cerrada el día previo (historial)
        $this->assertDatabaseHas('horarios_laborales', ['fisioterapeuta_id' => $carlos, 'dia_semana' => 2, 'vigente_hasta' => '2026-12-20']);
    }

    public function test_descanso_fuera_del_bloque_se_rechaza(): void
    {
        $this->como('admin');
        $this->putJson('/api/v1/fisioterapeutas/'.$this->fisioId('carlos').'/horarios', [
            'vigenteDesde' => '2026-12-21',
            'bloques' => [['diaSemana' => 1, 'horaInicio' => '09:00', 'horaFin' => '12:00', 'descansos' => [['horaInicio' => '12:00', 'horaFin' => '13:00']]]],
        ])->assertStatus(422)->assertJsonPath('error.code', 'DESCANSO_INVALIDO');
    }

    public function test_bloques_traslapados_o_fuera_del_horario_de_la_clinica_se_rechazan(): void
    {
        $this->como('admin');
        $url = '/api/v1/fisioterapeutas/'.$this->fisioId('carlos').'/horarios';

        $this->putJson($url, ['vigenteDesde' => '2026-12-21', 'bloques' => [
            ['diaSemana' => 2, 'horaInicio' => '08:00', 'horaFin' => '12:00'],
            ['diaSemana' => 2, 'horaInicio' => '11:00', 'horaFin' => '15:00'],
        ]])->assertStatus(422)->assertJsonPath('error.code', 'BLOQUES_TRASLAPADOS');

        $this->putJson($url, ['vigenteDesde' => '2026-12-21', 'bloques' => [
            ['diaSemana' => 6, 'horaInicio' => '08:00', 'horaFin' => '15:00'],   // sábado la clínica cierra 13:00
        ]])->assertStatus(422)->assertJsonPath('error.code', 'FUERA_HORARIO_CLINICA');

        $this->putJson($url, ['vigenteDesde' => '2026-12-21', 'bloques' => [
            ['diaSemana' => 7, 'horaInicio' => '08:00', 'horaFin' => '12:00'],   // domingo cerrado
        ]])->assertStatus(422)->assertJsonPath('error.code', 'CLINICA_CERRADA');
    }

    public function test_un_fisio_no_ve_el_horario_de_otro(): void
    {
        $this->como('carlos');
        $this->getJson('/api/v1/fisioterapeutas/'.$this->fisioId('sofia').'/horarios')->assertForbidden();
        $this->getJson('/api/v1/fisioterapeutas/'.$this->fisioId('carlos').'/horarios')->assertOk();
    }

    public function test_fisio_solicita_ausencia_y_admin_la_aprueba(): void
    {
        $this->como('carlos');
        $id = $this->postJson('/api/v1/ausencias', [
            'tipoAusenciaId' => 1, 'inicio' => $this->local('2026-12-18 09:00'), 'fin' => $this->local('2026-12-18 18:00'), 'motivo' => 'Vacaciones',
        ])->assertCreated()->assertJsonPath('estado', 'SOLICITADA')->json('id');

        $this->como('admin');
        $this->postJson("/api/v1/ausencias/{$id}/aprobar")->assertOk()->assertJsonPath('estado', 'APROBADA');
        $this->postJson("/api/v1/ausencias/{$id}/rechazar")->assertStatus(409);
    }
}
