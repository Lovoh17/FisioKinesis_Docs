<?php

namespace Tests\Feature;

use Illuminate\Support\Facades\DB;
use Tests\TestCase;

/** M07 atención clínica y planes · M03 dashboard */
class AtencionDashboardTest extends TestCase
{
    private function citaHoy(string $fisio = 'ana', string $hora = '09:00', ?int $planId = null, bool $elegido = false): array
    {
        $this->como('recepcion');

        return $this->postJson('/api/v1/citas', [
            'pacienteId' => $this->pacienteDemoId(), 'servicioId' => 2, 'modalidad' => 'CLINICA',
            'fisioterapeutaId' => $this->fisioId($fisio), 'fisioElegido' => $elegido,
            'inicio' => $this->local("2026-12-14 {$hora}"), 'planId' => $planId,
        ])->assertCreated()->json();
    }

    private function nota(array $extra = []): array
    {
        return array_merge(['evaInicial' => 7, 'evaFinal' => 4, 'observaciones' => 'Mejora en flexión lumbar',
            'indicaciones' => 'Ejercicios de Williams 2 veces al día', 'tecnicas' => [1, 3, 11]], $extra);
    }

    // ---------- M07 ----------
    public function test_flujo_completo_checkin_iniciar_finalizar_con_nota(): void
    {
        $cita = $this->citaHoy();
        $this->postJson("/api/v1/citas/{$cita['id']}/check-in")->assertOk();

        $this->como('ana');
        $this->postJson("/api/v1/citas/{$cita['id']}/iniciar")->assertOk()->assertJsonPath('estado', 'EN_CURSO');
        $r = $this->postJson("/api/v1/citas/{$cita['id']}/finalizar", $this->nota())->assertOk();

        $r->assertJsonPath('estado', 'COMPLETADA')
            ->assertJsonPath('nota.evaInicial', 7)->assertJsonPath('nota.evaFinal', 4)
            ->assertJsonCount(3, 'nota.tecnicas');
        $asis = DB::table('cita_asistencias')->where('cita_id', $cita['id'])->first();
        $this->assertNotNull($asis->check_in_at);
        $this->assertNotNull($asis->fin_real);
    }

    public function test_otro_fisio_no_puede_atender_la_cita(): void
    {
        $cita = $this->citaHoy();
        $this->como('carlos');
        $this->postJson("/api/v1/citas/{$cita['id']}/iniciar")->assertForbidden();
    }

    public function test_no_se_finaliza_sin_iniciar_y_eva_fuera_de_rango_se_rechaza(): void
    {
        $cita = $this->citaHoy();
        $this->como('ana');
        $this->postJson("/api/v1/citas/{$cita['id']}/finalizar", $this->nota())->assertStatus(409)->assertJsonPath('error.code', 'TRANSICION_INVALIDA');

        $this->postJson("/api/v1/citas/{$cita['id']}/iniciar")->assertOk();
        $this->postJson("/api/v1/citas/{$cita['id']}/finalizar", $this->nota(['evaFinal' => 11]))
            ->assertStatus(422)->assertJsonStructure(['error' => ['details' => ['evaFinal']]]);
    }

    public function test_nota_editable_48_horas_y_luego_solo_adendum(): void
    {
        $cita = $this->citaHoy();
        $this->como('ana');
        $this->postJson("/api/v1/citas/{$cita['id']}/iniciar");
        $this->postJson("/api/v1/citas/{$cita['id']}/finalizar", $this->nota());

        $this->putJson("/api/v1/citas/{$cita['id']}/nota", $this->nota(['evaFinal' => 3]))->assertOk()->assertJsonPath('evaFinal', 3);

        $this->travel(49)->hours();
        $this->putJson("/api/v1/citas/{$cita['id']}/nota", $this->nota(['evaFinal' => 2]))->assertStatus(409)->assertJsonPath('error.code', 'NOTA_BLOQUEADA');
        $this->postJson("/api/v1/citas/{$cita['id']}/nota/adendum", ['texto' => 'Corrección: EVA final 2'])
            ->assertCreated()->assertJsonCount(1, 'adendums');
    }

    public function test_plan_de_tratamiento_cuenta_sesiones_desde_las_citas_completadas(): void
    {
        $this->como('ana');
        $plan = $this->postJson('/api/v1/pacientes/'.$this->pacienteDemoId().'/planes', [
            'diagnostico' => 'Lumbalgia mecánica', 'objetivo' => 'Reducir dolor', 'sesionesPrescritas' => 2,
        ])->assertCreated()->assertJsonPath('sesionesRealizadas', 0)->json('id');

        foreach (['07:00', '09:00'] as $i => $hora) {
            $cita = $this->citaHoy('ana', $hora, $plan);
            $this->como('ana');
            $this->postJson("/api/v1/citas/{$cita['id']}/iniciar");
            $r = $this->postJson("/api/v1/citas/{$cita['id']}/finalizar", $this->nota(['evaFinal' => 5 - $i]))->assertOk();
        }

        $r->assertJsonPath('plan.sesionesRealizadas', 2)->assertJsonPath('plan.sesionesRestantes', 0)->assertJsonPath('plan.alcanzoPrescritas', true);
        $this->getJson("/api/v1/planes/{$plan}")->assertOk()->assertJsonCount(2, 'evolucion')->assertJsonPath('evolucion.1.evaFinal', 4);

        $this->postJson("/api/v1/planes/{$plan}/cerrar", ['estado' => 'COMPLETADO'])->assertOk()->assertJsonPath('estado', 'COMPLETADO');
        $this->postJson("/api/v1/planes/{$plan}/cerrar", ['estado' => 'COMPLETADO'])->assertStatus(409);
    }

    // ---------- M03 ----------
    public function test_dashboard_admin_muestra_kpis_de_la_clinica(): void
    {
        $c1 = $this->citaHoy('ana', '09:00', elegido: true);   // Q300
        $this->citaHoy('carlos', '10:00');                      // Q250
        $this->postJson("/api/v1/ordenes/{$c1['orden']['id']}/pagos", ['metodo' => 'EFECTIVO', 'monto' => 300])->assertCreated();

        $this->como('admin');
        $r = $this->getJson('/api/v1/dashboard/resumen')->assertOk();

        $r->assertJsonPath('alcance', 'CLINICA')
            ->assertJsonPath('citasHoy.total', 2)
            ->assertJsonPath('citasHoy.porEstado.PROGRAMADA', 2)
            ->assertJsonPath('ingresos.hoy', 300)
            ->assertJsonPath('porCobrar', 250)
            ->assertJsonPath('reservasPorCanal30d.RECEPCION', 2)
            ->assertJsonStructure(['ocupacion' => ['minutosDisponibles', 'minutosReservados', 'porcentaje'], 'alertas', 'proximasCitas']);

        // Lunes: Ana 9 h, Carlos 8 h, Sofía 7.5 h = 1470 min laborales; 120 reservados → 8.2 %
        $r->assertJsonPath('ocupacion.minutosDisponibles', 1470)->assertJsonPath('ocupacion.minutosReservados', 120)->assertJsonPath('ocupacion.porcentaje', 8.2);
    }

    public function test_dashboard_del_fisio_solo_con_lo_suyo_y_sin_finanzas(): void
    {
        $this->citaHoy('ana', '09:00');
        $this->citaHoy('carlos', '10:00');

        $this->como('carlos');
        $r = $this->getJson('/api/v1/dashboard/resumen')->assertOk();
        $r->assertJsonPath('alcance', 'FISIOTERAPEUTA')->assertJsonPath('citasHoy.total', 1)
            ->assertJsonMissingPath('ingresos')->assertJsonMissingPath('alertas')
            ->assertJsonPath('ocupacion.minutosDisponibles', 480);
    }

    public function test_tasa_de_no_show_y_alerta_de_reincidentes(): void
    {
        // tres no-shows en días anteriores
        foreach (['2026-12-07', '2026-12-08', '2026-12-09'] as $f) {
            $id = DB::table('citas')->insertGetId([
                'codigo_reserva' => substr(md5($f), 0, 8), 'paciente_id' => $this->pacienteDemoId(), 'fisioterapeuta_id' => $this->fisioId('ana'),
                'servicio_id' => 2, 'modalidad' => 'CLINICA', 'consultorio_id' => 1, 'inicio' => "{$f} 15:00:00", 'fin' => "{$f} 16:00:00",
                'estado' => 'NO_ASISTIO', 'canal_reserva' => 'RECEPCION', 'creado_por' => 1, 'created_at' => now(), 'updated_at' => now(),
            ]);
        }
        $this->como('admin');
        $this->getJson('/api/v1/dashboard/resumen')->assertOk()
            ->assertJsonPath('noShow30d.noShows', 3)->assertJsonPath('noShow30d.tasa', 100)
            ->assertJsonPath('alertas.pacientesConInasistencias.0.noShows', 3);

        // y el portal le bloquea la reserva en línea (RN-08)
        $this->como('paciente');
        $this->postJson('/api/v1/portal/reservas', ['servicioId' => 2, 'modalidad' => 'CLINICA', 'inicio' => $this->local('2026-12-15 09:00'), 'pago' => 'EN_CLINICA'])
            ->assertStatus(422)->assertJsonPath('error.code', 'RESERVA_BLOQUEADA');
    }
}
