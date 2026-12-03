<?php

namespace Tests\Feature;

use Illuminate\Support\Facades\DB;
use Tests\TestCase;

/** M09 portal de reservas · M10 pago en línea simulado */
class PortalTest extends TestCase
{
    private const VISA_OK = '4242 4242 4242 4242';

    protected function setUp(): void
    {
        parent::setUp();
        $this->como('paciente');
    }

    private function reservar(array $extra = []): \Illuminate\Testing\TestResponse
    {
        return $this->postJson('/api/v1/portal/reservas', array_merge([
            'servicioId' => 2, 'modalidad' => 'CLINICA', 'fisioterapeutaId' => $this->fisioId('ana'),
            'inicio' => $this->local('2026-12-15 09:00'), 'pago' => 'ONLINE',
        ], $extra));
    }

    private function pagar(int $ordenId, string $numero = self::VISA_OK, array $extra = []): \Illuminate\Testing\TestResponse
    {
        return $this->postJson("/api/v1/portal/ordenes/{$ordenId}/pagar", array_merge([
            'numero' => $numero, 'mesVence' => 12, 'anioVence' => 2028, 'cvv' => '123', 'titular' => 'MARIA RUIZ',
        ], $extra));
    }

    // ---------- Catálogo y fisios ----------
    public function test_portal_lista_servicios_reservables_con_precio(): void
    {
        $r = $this->getJson('/api/v1/portal/servicios')->assertOk();
        $ids = collect($r->json('data'))->pluck('id');
        $this->assertFalse($ids->contains(6));   // neurodesarrollo no es reservable en línea
        $this->assertEquals(['CLINICA' => 250, 'DOMICILIO' => 400], collect($r->json('data'))->firstWhere('id', 2)['precios']);
    }

    public function test_portal_muestra_fisios_con_su_recargo(): void
    {
        $r = $this->getJson('/api/v1/portal/fisioterapeutas?servicioId=2')->assertOk()->assertJsonPath('cualquiera.recargoEleccion', 0);
        $recargos = collect($r->json('data'))->pluck('recargoEleccion', 'id');
        $this->assertEquals(50, $recargos[$this->fisioId('ana')]);
        $this->assertEquals(35, $recargos[$this->fisioId('carlos')]);
        $this->assertEquals(0, $recargos[$this->fisioId('sofia')]);
    }

    public function test_personal_de_la_clinica_no_entra_al_portal_y_paciente_no_entra_a_la_clinica(): void
    {
        $this->getJson('/api/v1/usuarios')->assertForbidden();
        $this->getJson('/api/v1/citas?desde=2026-12-14&hasta=2026-12-20')->assertForbidden();
        $this->como('recepcion');
        $this->getJson('/api/v1/portal/citas')->assertForbidden();
    }

    // ---------- Disponibilidad ----------
    public function test_disponibilidad_del_portal_exige_2_horas_de_anticipacion(): void
    {
        // ahora = 08:00 local del lunes → el primer horario de hoy es a las 10:00
        $slots = collect($this->getJson('/api/v1/portal/disponibilidad?servicioId=2&modalidad=CLINICA&fisioterapeutaId='.$this->fisioId('ana').'&desde=2026-12-14&dias=1')
            ->assertOk()->json('data'))->pluck('inicio');
        $this->assertSame($this->local('2026-12-14 10:00'), $slots->first());
    }

    public function test_cualquiera_devuelve_un_horario_por_hora_sin_repetir(): void
    {
        $slots = collect($this->getJson('/api/v1/portal/disponibilidad?servicioId=2&modalidad=CLINICA&desde=2026-12-15&dias=1')->assertOk()->json('data'));
        $this->assertSame($slots->count(), $slots->pluck('inicio')->unique()->count());
        // a las 07:00 solo trabajan Ana y Sofía; sin carga gana el id menor (Ana)
        $this->assertSame($this->fisioId('ana'), $slots->firstWhere('inicio', $this->local('2026-12-15 07:00'))['fisioterapeutaId']);
    }

    // ---------- Reserva + pago ----------
    public function test_reserva_con_fisio_elegido_y_pago_aprobado(): void
    {
        $r = $this->reservar()->assertCreated();
        $r->assertJsonPath('cita.estado', 'PENDIENTE_PAGO')
            ->assertJsonPath('cita.fisioElegido', true)
            ->assertJsonPath('orden.total', 300)
            ->assertJsonPath('orden.detalles.1.concepto', 'RECARGO_ELECCION_FISIO')
            ->assertJsonPath('expiraEn', '2026-12-14T14:10:00Z');

        $p = $this->pagar($r->json('orden.id'))->assertOk();
        $p->assertJsonPath('cita.estado', 'PROGRAMADA')
            ->assertJsonPath('orden.saldo', 0)
            ->assertJsonPath('comprobante.marca', 'VISA')
            ->assertJsonPath('comprobante.ultimos4', '4242');

        $tx = DB::table('transacciones_simuladas')->first();
        $this->assertSame('4242', $tx->ultimos4);
        $this->assertSame('00', $tx->codigo_respuesta);
        // nunca se guarda el número completo ni el CVV
        $this->assertStringNotContainsString('4242424242424242', json_encode(DB::table('transacciones_simuladas')->get()));
        $this->assertStringNotContainsString('4242424242424242', json_encode(DB::table('pagos')->get()));
    }

    public function test_reserva_cualquiera_sin_recargo_pagando_en_clinica(): void
    {
        $r = $this->reservar(['fisioterapeutaId' => null, 'pago' => 'EN_CLINICA'])->assertCreated();
        $r->assertJsonPath('cita.estado', 'PROGRAMADA')
            ->assertJsonPath('cita.fisioElegido', false)
            ->assertJsonPath('orden.total', 250)
            ->assertJsonPath('expiraEn', null)
            ->assertJsonCount(1, 'orden.detalles');
    }

    public function test_pago_rechazado_registra_intento_y_permite_reintentar(): void
    {
        $orden = $this->reservar()->json('orden.id');

        $this->pagar($orden, '4000 0000 0000 9995')->assertStatus(402)
            ->assertJsonPath('error.code', 'PAGO_RECHAZADO')
            ->assertJsonPath('error.details.codigoRespuesta', '51')
            ->assertJsonPath('error.details.intentosRestantes', 2);
        $this->assertDatabaseHas('pagos', ['orden_id' => $orden, 'estado' => 'RECHAZADO']);

        $this->pagar($orden)->assertOk()->assertJsonPath('cita.estado', 'PROGRAMADA');
    }

    public function test_tres_rechazos_agotan_los_intentos(): void
    {
        $orden = $this->reservar()->json('orden.id');
        foreach (['4000 0000 0000 0002', '4000 0000 0000 9995', '4000 0000 0000 0069'] as $n) {
            $this->pagar($orden, $n)->assertStatus(402);
        }
        $this->pagar($orden)->assertStatus(422)->assertJsonPath('error.code', 'INTENTOS_AGOTADOS');
    }

    public function test_tarjeta_con_formato_invalido_no_llega_a_la_pasarela(): void
    {
        $orden = $this->reservar()->json('orden.id');
        $this->pagar($orden, '4242 4242 4242 4241', ['mesVence' => 1, 'anioVence' => 2020, 'cvv' => '12'])
            ->assertStatus(422)->assertJsonPath('error.code', 'TARJETA_INVALIDA')
            ->assertJsonStructure(['error' => ['details' => ['numero', 'vencimiento', 'cvv']]]);
        $this->assertDatabaseCount('pagos', 0);
    }

    public function test_la_retencion_bloquea_el_horario_y_al_vencer_se_libera(): void
    {
        $r = $this->reservar()->assertCreated();

        // Otro paciente no puede tomar ese horario mientras está retenido
        $this->como('recepcion');
        $otro = $this->postJson('/api/v1/pacientes', ['nombres' => 'Otro', 'apellidos' => 'Paciente', 'telefono' => '1'])->json('id');
        $cita = fn () => $this->postJson('/api/v1/citas', ['pacienteId' => $otro, 'servicioId' => 2, 'modalidad' => 'CLINICA',
            'fisioterapeutaId' => $this->fisioId('ana'), 'inicio' => $this->local('2026-12-15 09:00')]);
        $cita()->assertStatus(409);

        // Pasan 11 minutos: pagar ya no se puede y el horario queda libre
        $this->travel(11)->minutes();
        $this->como('paciente');
        $this->pagar($r->json('orden.id'))->assertStatus(409)->assertJsonPath('error.code', 'RESERVA_EXPIRADA');
        $this->assertDatabaseHas('citas', ['id' => $r->json('cita.id'), 'estado' => 'EXPIRADA']);
        $this->assertDatabaseHas('ordenes', ['id' => $r->json('orden.id'), 'estado' => 'EXPIRADA']);

        $this->como('recepcion');
        $cita()->assertCreated();
    }

    public function test_comando_expira_retenciones_vencidas(): void
    {
        $id = $this->reservar()->json('cita.id');
        $this->travel(11)->minutes();

        $this->artisan('citas:expirar-retenciones')->expectsOutput('Retenciones expiradas: 1')->assertSuccessful();
        $this->assertDatabaseHas('citas', ['id' => $id, 'estado' => 'EXPIRADA']);
        $this->assertDatabaseHas('cita_historial', ['cita_id' => $id, 'estado_nuevo' => 'EXPIRADA', 'usuario_id' => null]);
    }

    // ---------- Reglas del portal ----------
    public function test_no_se_reserva_con_menos_de_2_horas_ni_a_mas_de_60_dias(): void
    {
        $this->reservar(['inicio' => $this->local('2026-12-14 09:00')])->assertStatus(422)->assertJsonPath('error.code', 'FUERA_DE_VENTANA');
        $this->reservar(['inicio' => $this->local('2027-03-01 09:00')])->assertStatus(422)->assertJsonPath('error.code', 'FUERA_DE_VENTANA');
    }

    public function test_maximo_tres_citas_activas(): void
    {
        foreach (['2026-12-15 07:00', '2026-12-15 08:00', '2026-12-15 09:00'] as $h) {
            $this->reservar(['inicio' => $this->local($h), 'pago' => 'EN_CLINICA'])->assertCreated();
        }
        $this->reservar(['inicio' => $this->local('2026-12-16 09:00')])->assertStatus(422)->assertJsonPath('error.code', 'LIMITE_CITAS');
    }

    public function test_servicio_no_reservable_en_linea(): void
    {
        $this->reservar(['servicioId' => 6, 'fisioterapeutaId' => $this->fisioId('sofia')])
            ->assertStatus(422)->assertJsonPath('error.code', 'SERVICIO_NO_DISPONIBLE');
    }

    public function test_domicilio_desde_el_portal_con_direccion_propia(): void
    {
        $dir = DB::table('direcciones')->value('id');
        $this->reservar(['modalidad' => 'DOMICILIO', 'fisioterapeutaId' => null, 'direccionId' => $dir, 'pago' => 'EN_CLINICA'])
            ->assertCreated()->assertJsonPath('cita.fisioterapeutaId', $this->fisioId('sofia'))->assertJsonPath('orden.total', 400);
    }

    // ---------- Mis citas, cancelar, reembolso ----------
    public function test_mis_citas_separa_proximas_e_historial(): void
    {
        $this->reservar(['pago' => 'EN_CLINICA'])->assertCreated();
        $this->getJson('/api/v1/portal/citas')->assertOk()->assertJsonCount(1, 'proximas')->assertJsonCount(0, 'historial');
    }

    public function test_cancelar_a_tiempo_una_cita_pagada_genera_reembolso_simulado(): void
    {
        $r = $this->reservar();
        $this->pagar($r->json('orden.id'))->assertOk();

        $this->postJson('/api/v1/portal/citas/'.$r->json('cita.id').'/cancelar', ['detalle' => 'Viaje'])
            ->assertOk()->assertJsonPath('estado', 'CANCELADA')->assertJsonPath('orden.estado', 'ANULADA');

        $this->assertDatabaseHas('pagos', ['orden_id' => $r->json('orden.id'), 'estado' => 'REEMBOLSADO']);
        $this->assertDatabaseHas('transacciones_simuladas', ['tipo' => 'REEMBOLSO', 'ultimos4' => '4242']);
    }

    public function test_cancelacion_tardia_no_reembolsa(): void
    {
        $r = $this->reservar(['inicio' => $this->local('2026-12-14 15:00')]);   // hoy, en 7 h
        $this->pagar($r->json('orden.id'))->assertOk();

        $this->postJson('/api/v1/portal/citas/'.$r->json('cita.id').'/cancelar')
            ->assertOk()->assertJsonPath('cancelacion.es_tardia', 1);
        $this->assertDatabaseHas('pagos', ['orden_id' => $r->json('orden.id'), 'estado' => 'APROBADO']);
    }

    public function test_un_paciente_no_puede_tocar_citas_de_otro(): void
    {
        $this->como('recepcion');
        $otro = $this->postJson('/api/v1/pacientes', ['nombres' => 'Ajeno', 'apellidos' => 'X', 'telefono' => '1'])->json('id');
        $citaAjena = $this->postJson('/api/v1/citas', ['pacienteId' => $otro, 'servicioId' => 2, 'modalidad' => 'CLINICA',
            'fisioterapeutaId' => $this->fisioId('carlos'), 'inicio' => $this->local('2026-12-15 10:00')])->json();

        $this->como('paciente');
        $this->postJson("/api/v1/portal/citas/{$citaAjena['id']}/cancelar")->assertNotFound();
        $this->pagar($citaAjena['orden']['id'])->assertNotFound();
    }
}
