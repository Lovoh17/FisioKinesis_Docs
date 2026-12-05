<?php

namespace Tests\Feature;

use Illuminate\Support\Facades\DB;
use Tests\TestCase;

/** M06 pacientes · M04 citas, disponibilidad y calendario · M08 caja */
class AgendaClinicaTest extends TestCase
{
    /** Martes 15/12/2026 (Ana: 07–17, almuerzo 12–13). */
    private function crearCita(array $extra = []): \Illuminate\Testing\TestResponse
    {
        return $this->postJson('/api/v1/citas', array_merge([
            'pacienteId' => $this->pacienteDemoId(),
            'servicioId' => 2,
            'modalidad' => 'CLINICA',
            'fisioterapeutaId' => $this->fisioId('ana'),
            'inicio' => $this->local('2026-12-15 09:00'),
        ], $extra));
    }

    private function nuevoPaciente(string $nombre = 'Pedro'): int
    {
        return $this->postJson('/api/v1/pacientes', [
            'nombres' => $nombre, 'apellidos' => 'Prueba', 'telefono' => '5555-'.random_int(1000, 9999),
        ])->assertCreated()->json('id');
    }

    // ---------- M06 ----------
    public function test_recepcion_registra_y_busca_pacientes(): void
    {
        $this->como('recepcion');
        $r = $this->postJson('/api/v1/pacientes', [
            'nombres' => 'Juana', 'apellidos' => 'Pérez López', 'telefono' => '5123-4567',
            'tipoDocumento' => 'DPI', 'numeroDocumento' => '1234567890101',
            'contactoEmergencia' => ['nombre' => 'Mario Pérez', 'parentesco' => 'Hijo', 'telefono' => '5000-0000'],
            'direccion' => ['linea1' => '5a avenida 10-20', 'zona' => 1, 'municipioId' => 1],
        ])->assertCreated();

        $this->assertMatchesRegularExpression('/^FK-\d{6}$/', $r->json('codigoExpediente'));
        $this->getJson('/api/v1/pacientes?q=juana per')->assertOk()->assertJsonCount(1, 'data');
        $this->getJson('/api/v1/pacientes?q=5123')->assertOk()->assertJsonPath('data.0.nombres', 'Juana');

        $this->postJson('/api/v1/pacientes', ['nombres' => 'Otra', 'apellidos' => 'Persona', 'telefono' => '1',
            'tipoDocumento' => 'DPI', 'numeroDocumento' => '1234567890101'])->assertStatus(409)->assertJsonPath('error.code', 'PACIENTE_DUPLICADO');
    }

    public function test_recepcion_no_ve_datos_clinicos_y_admin_si_con_auditoria(): void
    {
        $id = $this->pacienteDemoId();
        $this->como('recepcion');
        $this->getJson("/api/v1/pacientes/{$id}")->assertOk()->assertJsonMissingPath('condiciones');

        $this->como('admin');
        $this->getJson("/api/v1/pacientes/{$id}")->assertOk()->assertJsonPath('condiciones.0.tipo', 'ALERGIA');
        $this->assertDatabaseHas('auditoria', ['accion' => 'READ', 'entidad' => 'pacientes', 'entidad_id' => $id]);
    }

    public function test_fisio_solo_ve_a_sus_pacientes(): void
    {
        $this->como('recepcion');
        $this->crearCita()->assertCreated();   // paciente demo con Ana

        $this->como('carlos');
        $this->getJson('/api/v1/pacientes/'.$this->pacienteDemoId())->assertForbidden();
        $this->getJson('/api/v1/pacientes')->assertOk()->assertJsonCount(0, 'data');

        $this->como('ana');
        $this->getJson('/api/v1/pacientes/'.$this->pacienteDemoId())->assertOk()->assertJsonStructure(['condiciones']);
    }

    // ---------- M04 · crear ----------
    public function test_crear_cita_asigna_consultorio_codigo_y_genera_orden(): void
    {
        $this->como('recepcion');
        $r = $this->crearCita(['fisioElegido' => true])->assertCreated();

        $r->assertJsonPath('estado', 'PROGRAMADA')
            ->assertJsonPath('inicio', '2026-12-15T15:00:00Z')
            ->assertJsonPath('fin', '2026-12-15T16:00:00Z')
            ->assertJsonPath('consultorioId', 1)
            ->assertJsonPath('fisioElegido', true)
            ->assertJsonPath('orden.total', 300)       // Q250 sesión + Q50 recargo de Ana
            ->assertJsonPath('orden.saldo', 300);
        $this->assertMatchesRegularExpression('/^[A-Z2-9]{8}$/', $r->json('codigoReserva'));
        $this->assertDatabaseHas('cita_historial', ['cita_id' => $r->json('id'), 'estado_nuevo' => 'PROGRAMADA']);
    }

    public function test_sin_elegir_fisio_no_hay_recargo(): void
    {
        $this->como('recepcion');
        $this->crearCita(['fisioElegido' => false])->assertCreated()->assertJsonPath('orden.total', 250);
    }

    public function test_cita_en_el_almuerzo_se_rechaza(): void
    {
        $this->como('recepcion');
        $this->crearCita(['inicio' => $this->local('2026-12-15 11:30')])
            ->assertStatus(422)->assertJsonPath('error.code', 'FUERA_DE_HORARIO');
    }

    public function test_cita_en_dia_libre_o_feriado_se_rechaza(): void
    {
        $this->como('recepcion');
        $this->crearCita(['inicio' => $this->local('2026-12-17 14:00')])   // jueves por la tarde: Ana solo trabaja de 07:00 a 12:00
            ->assertStatus(422)->assertJsonPath('error.code', 'FUERA_DE_HORARIO');
        $this->crearCita(['inicio' => $this->local('2026-12-25 09:00')])
            ->assertStatus(422)->assertJsonPath('error.code', 'FERIADO');
    }

    public function test_traslape_del_mismo_fisio_responde_409(): void
    {
        $this->como('recepcion');
        $this->crearCita()->assertCreated();
        $otro = $this->nuevoPaciente();

        $this->crearCita(['pacienteId' => $otro, 'inicio' => $this->local('2026-12-15 09:30')])
            ->assertStatus(409)->assertJsonPath('error.code', 'CITA_TRASLAPE')->assertJsonPath('error.details.recurso', 'FISIOTERAPEUTA');
    }

    public function test_paciente_no_puede_estar_en_dos_citas_a_la_vez(): void
    {
        $this->como('recepcion');
        $this->crearCita()->assertCreated();
        $this->crearCita(['fisioterapeutaId' => $this->fisioId('carlos'), 'inicio' => $this->local('2026-12-15 09:15')])
            ->assertStatus(409)->assertJsonPath('error.details.recurso', 'PACIENTE');
    }

    public function test_dos_consultorios_permiten_dos_citas_simultaneas_y_el_tercero_no_cabe(): void
    {
        $this->como('recepcion');
        $p2 = $this->nuevoPaciente('B');
        $p3 = $this->nuevoPaciente('C');

        $this->crearCita()->assertCreated()->assertJsonPath('consultorioId', 1);
        $this->crearCita(['pacienteId' => $p2, 'fisioterapeutaId' => $this->fisioId('carlos'), 'inicio' => $this->local('2026-12-15 09:00')])
            ->assertCreated()->assertJsonPath('consultorioId', 2);
        $this->crearCita(['pacienteId' => $p3, 'fisioterapeutaId' => $this->fisioId('sofia'), 'inicio' => $this->local('2026-12-15 09:00')])
            ->assertStatus(409)->assertJsonPath('error.details.recurso', 'CONSULTORIO');
    }

    public function test_domicilio_reserva_buffer_de_traslado_y_exige_direccion(): void
    {
        $this->como('recepcion');
        $sofia = $this->fisioId('sofia');
        $dir = DB::table('direcciones')->value('id');

        $this->crearCita(['modalidad' => 'DOMICILIO', 'fisioterapeutaId' => $sofia, 'inicio' => $this->local('2026-12-15 08:00')])
            ->assertStatus(422)->assertJsonPath('error.code', 'LUGAR_REQUERIDO');

        $r = $this->crearCita(['modalidad' => 'DOMICILIO', 'fisioterapeutaId' => $sofia, 'direccionId' => $dir, 'inicio' => $this->local('2026-12-15 08:00')])
            ->assertCreated()->assertJsonPath('consultorioId', null)->assertJsonPath('orden.total', 400);
        $this->assertSame('2026-12-15T13:30:00Z', $r->json('bloqueoInicio'));   // 07:30 local
        $this->assertSame('2026-12-15T15:30:00Z', $r->json('bloqueoFin'));      // 09:30 local

        // 09:15 en clínica choca con el traslado de regreso (hasta 09:30)
        $this->crearCita(['pacienteId' => $this->nuevoPaciente(), 'fisioterapeutaId' => $sofia, 'inicio' => $this->local('2026-12-15 09:15')])
            ->assertStatus(409)->assertJsonPath('error.details.recurso', 'FISIOTERAPEUTA');
    }

    public function test_fisio_que_no_va_a_domicilio_se_rechaza(): void
    {
        $this->como('recepcion');
        $this->crearCita(['modalidad' => 'DOMICILIO', 'direccionId' => DB::table('direcciones')->value('id')])
            ->assertStatus(422)->assertJsonPath('error.code', 'FISIO_NO_DOMICILIO');
    }

    public function test_ausencia_aprobada_bloquea_la_agenda(): void
    {
        $this->como('admin');
        $this->postJson('/api/v1/ausencias', ['fisioterapeutaId' => $this->fisioId('ana'), 'tipoAusenciaId' => 3,
            'inicio' => $this->local('2026-12-15 07:00'), 'fin' => $this->local('2026-12-15 12:00')])->assertCreated();

        $this->crearCita()->assertStatus(422)->assertJsonPath('error.code', 'FISIO_AUSENTE');
    }

    public function test_sin_fisio_asigna_al_de_menor_carga(): void
    {
        $this->como('recepcion');
        // Ana (id menor) ya tiene una cita ese día → la siguiente "cualquiera" a las 10:00 va a Carlos
        $this->crearCita(['inicio' => $this->local('2026-12-15 07:00')])->assertCreated();
        $r = $this->crearCita(['pacienteId' => $this->nuevoPaciente(), 'fisioterapeutaId' => null, 'inicio' => $this->local('2026-12-15 10:00')])->assertCreated();

        $this->assertSame($this->fisioId('carlos'), $r->json('fisioterapeutaId'));
        $this->assertFalse($r->json('fisioElegido'));
    }

    // ---------- M04 · ciclo de vida ----------
    public function test_transiciones_validas_e_invalidas(): void
    {
        $this->como('recepcion');
        $id = $this->crearCita()->json('id');

        $this->postJson("/api/v1/citas/{$id}/confirmar")->assertOk()->assertJsonPath('estado', 'CONFIRMADA');
        $this->postJson("/api/v1/citas/{$id}/confirmar")->assertStatus(409)->assertJsonPath('error.code', 'TRANSICION_INVALIDA');
        $this->postJson("/api/v1/citas/{$id}/no-show")->assertOk()->assertJsonPath('estado', 'NO_ASISTIO');
        $this->postJson("/api/v1/citas/{$id}/cancelar", ['motivoId' => 1, 'canceladoPor' => 'PACIENTE'])->assertStatus(409);
    }

    public function test_version_desactualizada_responde_409(): void
    {
        $this->como('recepcion');
        $id = $this->crearCita()->json('id');
        $this->postJson("/api/v1/citas/{$id}/confirmar", ['version' => 5])->assertStatus(409)->assertJsonPath('error.code', 'VERSION_CONFLICTO');
    }

    public function test_cancelacion_tardia_del_paciente_y_a_tiempo(): void
    {
        $this->como('recepcion');
        $tardia = $this->crearCita(['inicio' => $this->local('2026-12-14 15:00')])->json('id');   // hoy, en 7 h
        $aTiempo = $this->crearCita(['inicio' => $this->local('2026-12-16 09:00')])->json('id');

        $this->postJson("/api/v1/citas/{$tardia}/cancelar", ['motivoId' => 1, 'canceladoPor' => 'PACIENTE'])
            ->assertOk()->assertJsonPath('estado', 'CANCELADA')->assertJsonPath('cancelacion.es_tardia', 1);
        $this->postJson("/api/v1/citas/{$aTiempo}/cancelar", ['motivoId' => 1, 'canceladoPor' => 'PACIENTE'])
            ->assertOk()->assertJsonPath('cancelacion.es_tardia', 0)->assertJsonPath('orden.estado', 'ANULADA');
    }

    public function test_cancelar_libera_el_horario(): void
    {
        $this->como('recepcion');
        $id = $this->crearCita()->json('id');
        $this->postJson("/api/v1/citas/{$id}/cancelar", ['motivoId' => 5, 'canceladoPor' => 'CLINICA'])->assertOk();

        $this->crearCita(['pacienteId' => $this->nuevoPaciente()])->assertCreated();
    }

    public function test_reprogramar_crea_cita_vinculada_y_mueve_la_orden(): void
    {
        $this->como('recepcion');
        $orig = $this->crearCita()->json();

        $r = $this->postJson("/api/v1/citas/{$orig['id']}/reprogramar", ['inicio' => $this->local('2026-12-16 14:00')])->assertCreated();

        $r->assertJsonPath('citaOrigenId', $orig['id'])->assertJsonPath('estado', 'PROGRAMADA')
            ->assertJsonPath('orden.id', $orig['orden']['id']);
        $this->getJson("/api/v1/citas/{$orig['id']}")->assertJsonPath('estado', 'REPROGRAMADA');
    }

    public function test_reprogramar_a_horario_ocupado_no_pierde_la_cita_original(): void
    {
        $this->como('recepcion');
        $a = $this->crearCita()->json('id');
        $this->crearCita(['pacienteId' => $this->nuevoPaciente(), 'inicio' => $this->local('2026-12-15 14:00')])->assertCreated();

        $this->postJson("/api/v1/citas/{$a}/reprogramar", ['inicio' => $this->local('2026-12-15 14:30')])->assertStatus(409);
        $this->getJson("/api/v1/citas/{$a}")->assertJsonPath('estado', 'PROGRAMADA');   // rollback
    }

    public function test_fisio_ve_solo_sus_citas_y_no_puede_crear(): void
    {
        $this->como('recepcion');
        $this->crearCita()->assertCreated();

        $this->como('carlos');
        $this->getJson('/api/v1/citas?desde=2026-12-14&hasta=2026-12-20')->assertOk()->assertJsonCount(0, 'data');
        $this->crearCita()->assertForbidden();

        $this->como('ana');
        $this->getJson('/api/v1/citas?desde=2026-12-14&hasta=2026-12-20')->assertOk()->assertJsonCount(1, 'data');
    }

    // ---------- Disponibilidad y calendario ----------
    public function test_horarios_libres_respetan_almuerzo_y_citas(): void
    {
        $this->como('recepcion');
        $this->crearCita()->assertCreated();   // Ana 09:00–10:00

        $slots = collect($this->getJson('/api/v1/disponibilidad?servicioId=2&modalidad=CLINICA&fisioterapeutaId='.$this->fisioId('ana').'&desde=2026-12-15&dias=1')
            ->assertOk()->json('data'))->pluck('inicio');

        $this->assertTrue($slots->contains($this->local('2026-12-15 07:00')));
        $this->assertFalse($slots->contains($this->local('2026-12-15 09:00')));
        $this->assertFalse($slots->contains($this->local('2026-12-15 09:30')));
        $this->assertTrue($slots->contains($this->local('2026-12-15 10:00')));
        $this->assertTrue($slots->contains($this->local('2026-12-15 11:00')));
        $this->assertFalse($slots->contains($this->local('2026-12-15 11:15')));   // terminaría en el almuerzo
        $this->assertFalse($slots->contains($this->local('2026-12-15 12:00')));
        $this->assertTrue($slots->contains($this->local('2026-12-15 13:00')));
        $this->assertSame($this->local('2026-12-15 16:00'), $slots->last());
    }

    public function test_calendario_entrega_bloques_descansos_feriados_y_citas(): void
    {
        $this->como('recepcion');
        $this->crearCita()->assertCreated();

        $r = $this->getJson('/api/v1/calendario?desde=2026-12-14&hasta=2026-12-25')->assertOk();
        $martes = collect($r->json('dias'))->firstWhere('fecha', '2026-12-15');
        $ana = collect($martes['fisioterapeutas'])->firstWhere('id', $this->fisioId('ana'));

        $this->assertSame([['inicio' => '12:00:00', 'fin' => '13:00:00', 'descripcion' => 'Almuerzo']], $ana['bloques'][0]['descansos']);
        $this->assertSame('Navidad', collect($r->json('dias'))->firstWhere('fecha', '2026-12-25')['feriado']['nombre']);
        $r->assertJsonCount(1, 'citas')->assertJsonCount(3, 'fisioterapeutas');
    }

    // ---------- M08 · caja ----------
    public function test_cobro_parcial_y_total_en_caja(): void
    {
        $this->como('recepcion');
        $ordenId = $this->crearCita(['fisioElegido' => true])->json('orden.id');

        $this->postJson("/api/v1/ordenes/{$ordenId}/pagos", ['metodo' => 'EFECTIVO', 'monto' => 100])
            ->assertCreated()->assertJsonPath('saldo', 200);
        $this->postJson("/api/v1/ordenes/{$ordenId}/pagos", ['metodo' => 'TARJETA_POS', 'monto' => 250])
            ->assertStatus(422)->assertJsonPath('error.code', 'MONTO_EXCEDE_SALDO');
        $this->postJson("/api/v1/ordenes/{$ordenId}/pagos", ['metodo' => 'TARJETA_ONLINE', 'monto' => 10])
            ->assertStatus(422)->assertJsonPath('error.code', 'METODO_INVALIDO');
        $this->postJson("/api/v1/ordenes/{$ordenId}/pagos", ['metodo' => 'TARJETA_POS', 'monto' => 200, 'referencia' => 'POS-123'])
            ->assertCreated()->assertJsonPath('saldo', 0)->assertJsonCount(2, 'pagos');
    }
}
