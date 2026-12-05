<?php

namespace Tests\Feature;

use App\Models\Usuario;
use App\Notifications\AvisoCita;
use App\Notifications\RestablecerContrasena;
use Illuminate\Support\Facades\Notification;
use Tests\TestCase;

/** RF-03 contraseña · RF-20 recurrentes · RF-32..35 reportes · RF-28 comprobante · RF-36 auditoría · idioma */
class CierreMvpTest extends TestCase
{
    // ---------- RF-03 ----------
    public function test_recuperar_y_restablecer_contrasena(): void
    {
        Notification::fake();
        $carlos = Usuario::where('email', 'carlos@fisioagenda.test')->first();

        $this->postJson('/api/v1/auth/forgot-password', ['email' => 'carlos@fisioagenda.test'])->assertOk()->assertJsonPath('ok', true);
        $token = null;
        Notification::assertSentTo($carlos, RestablecerContrasena::class, function (RestablecerContrasena $n) use (&$token, $carlos) {
            $token = $n->token;

            return str_contains($n->toMail($carlos)->actionUrl, '/#/restablecer?token=');
        });

        $this->postJson('/api/v1/auth/reset-password', ['email' => 'carlos@fisioagenda.test', 'token' => 'malo', 'password' => 'nueva12345', 'password_confirmation' => 'nueva12345'])
            ->assertStatus(422)->assertJsonPath('error.code', 'TOKEN_INVALIDO');
        $this->postJson('/api/v1/auth/reset-password', ['email' => 'carlos@fisioagenda.test', 'token' => $token, 'password' => 'nueva12345', 'password_confirmation' => 'nueva12345'])
            ->assertOk();
        $this->postJson('/api/v1/auth/login', ['email' => 'carlos@fisioagenda.test', 'password' => 'nueva12345'])->assertOk();
    }

    public function test_olvide_contrasena_no_revela_si_el_correo_existe(): void
    {
        Notification::fake();
        $a = $this->postJson('/api/v1/auth/forgot-password', ['email' => 'nadie@correo.test'])->assertOk()->json('mensaje');
        $b = $this->postJson('/api/v1/auth/forgot-password', ['email' => 'ana@fisioagenda.test'])->assertOk()->json('mensaje');
        $this->assertSame($a, $b);
    }

    // ---------- Idioma ----------
    public function test_mensajes_de_validacion_en_espanol(): void
    {
        $this->postJson('/api/v1/auth/login', ['email' => 'x'])
            ->assertStatus(422)
            ->assertJsonPath('error.details.email.0', 'Escriba un correo electrónico válido.')
            ->assertJsonPath('error.details.password.0', 'Indique la contraseña.');
    }

    // ---------- RF-20 ----------
    public function test_citas_recurrentes_crea_la_serie_e_informa_choques(): void
    {
        Notification::fake();
        $this->como('recepcion');
        // Ocupa el miércoles 16 a las 10:00 con otro paciente
        $otro = $this->postJson('/api/v1/pacientes', ['nombres' => 'Otro', 'apellidos' => 'P', 'telefono' => '1'])->json('id');
        $this->postJson('/api/v1/citas', ['pacienteId' => $otro, 'servicioId' => 2, 'modalidad' => 'CLINICA', 'fisioterapeutaId' => $this->fisioId('ana'),
            'inicio' => $this->local('2026-12-16 10:00')])->assertCreated();
        Notification::fake();   // reinicia el conteo

        $r = $this->postJson('/api/v1/citas/recurrentes', [
            'pacienteId' => $this->pacienteDemoId(), 'servicioId' => 2, 'modalidad' => 'CLINICA', 'fisioterapeutaId' => $this->fisioId('ana'),
            'fechaInicio' => '2026-12-14', 'hora' => '10:00', 'diasSemana' => [1, 3, 5], 'sesiones' => 4,
        ])->assertCreated();

        $this->assertCount(4, $r->json('creadas'));
        $this->assertSame(['2026-12-14', '2026-12-18', '2026-12-21', '2026-12-23'], array_column($r->json('creadas'), 'fecha'));
        $this->assertSame('2026-12-16', $r->json('fallidas.0.fecha'));
        $this->assertSame('CITA_TRASLAPE', $r->json('fallidas.0.codigo'));
        // un solo correo al paciente por toda la serie
        Notification::assertSentToTimes(Usuario::where('email', 'paciente@fisioagenda.test')->first(), AvisoCita::class, 1);
    }

    // ---------- RF-32 a RF-35 ----------
    private function citaPagada(): void
    {
        $this->como('recepcion');
        $orden = $this->postJson('/api/v1/citas', ['pacienteId' => $this->pacienteDemoId(), 'servicioId' => 2, 'modalidad' => 'CLINICA',
            'fisioterapeutaId' => $this->fisioId('ana'), 'fisioElegido' => true, 'inicio' => $this->local('2026-12-15 09:00')])->json('orden.id');
        $this->postJson("/api/v1/ordenes/{$orden}/pagos", ['metodo' => 'EFECTIVO', 'monto' => 300])->assertCreated();
    }

    public function test_reporte_de_ocupacion_por_fisio_y_consultorio(): void
    {
        $this->citaPagada();
        $r = $this->getJson('/api/v1/reportes/ocupacion?desde=2026-12-15&hasta=2026-12-15')->assertOk();

        $r->assertJsonPath('titulo', 'Ocupación de la agenda')->assertJsonCount(2, 'tablas');
        $ana = collect($r->json('tablas.0.filas'))->first(fn ($f) => str_contains($f[0], 'Ana'));
        $this->assertSame(['1', '9.00 h', '1.00 h', '11.1 %'], [$ana[1], $ana[2], $ana[3], $ana[4]]);   // 9 h laborales, 1 h reservada (texto ya formateado)
    }

    public function test_reporte_de_inasistencias_con_motivos(): void
    {
        $this->como('recepcion');
        $id = $this->postJson('/api/v1/citas', ['pacienteId' => $this->pacienteDemoId(), 'servicioId' => 2, 'modalidad' => 'CLINICA',
            'fisioterapeutaId' => $this->fisioId('ana'), 'inicio' => $this->local('2026-12-15 09:00')])->json('id');
        $this->postJson("/api/v1/citas/{$id}/cancelar", ['motivoId' => 1, 'canceladoPor' => 'PACIENTE'])->assertOk();

        $r = $this->getJson('/api/v1/reportes/inasistencias?desde=2026-12-01&hasta=2026-12-31')->assertOk();
        $this->assertSame('Canceladas', $r->json('resumen.1.etiqueta') === 'No asistieron' ? $r->json('resumen.2.etiqueta') : null);
        $this->assertSame(['Enfermedad o malestar', 'Paciente', '1'], $r->json('tablas.1.filas.0'));
    }

    public function test_ingresos_solo_para_admin_y_exportacion_firmada(): void
    {
        $this->citaPagada();
        $this->getJson('/api/v1/reportes/ingresos')->assertForbidden();

        $this->como('admin');
        $r = $this->getJson('/api/v1/reportes/ingresos?desde=2026-12-14&hasta=2026-12-14')->assertOk();
        $r->assertJsonPath('resumen.0.valor', 'Q 300.00')->assertJsonPath('resumen.3.valor', 'Q 50.00');

        $csv = $this->getJson('/api/v1/reportes/ingresos/enlace?desde=2026-12-14&hasta=2026-12-14&formato=csv')->assertOk()->json('url');
        $resp = $this->get($csv)->assertOk()->assertHeader('Content-Type', 'text/csv; charset=UTF-8');
        $this->assertStringStartsWith("\xEF\xBB\xBF\"Ingresos\"", $resp->getContent());

        $pdf = $this->getJson('/api/v1/reportes/ocupacion/enlace?desde=2026-12-15&hasta=2026-12-15&formato=pdf')->json('url');
        $this->assertStringStartsWith('%PDF', $this->get($pdf)->assertOk()->getContent());

        // sin firma no se descarga
        $this->get(strtok($csv, '?').'?desde=2026-12-14&hasta=2026-12-14')->assertForbidden();
    }

    // ---------- RF-28 ----------
    public function test_comprobante_pdf_del_paciente_y_no_de_otros(): void
    {
        $this->citaPagada();
        $orden = \Illuminate\Support\Facades\DB::table('ordenes')->value('id');

        $this->como('paciente');
        $url = $this->getJson("/api/v1/comprobantes/{$orden}")->assertOk()->json('url');
        $this->assertStringStartsWith('%PDF', $this->get($url)->assertOk()->getContent());

        $this->como('recepcion');
        $otro = $this->postJson('/api/v1/pacientes', ['nombres' => 'Ajeno', 'apellidos' => 'X', 'telefono' => '1'])->json('id');
        $ordenAjena = $this->postJson('/api/v1/citas', ['pacienteId' => $otro, 'servicioId' => 2, 'modalidad' => 'CLINICA',
            'fisioterapeutaId' => $this->fisioId('carlos'), 'inicio' => $this->local('2026-12-15 10:00')])->json('orden.id');
        $this->como('paciente');
        $this->getJson("/api/v1/comprobantes/{$ordenAjena}")->assertForbidden();
    }

    // ---------- RF-36 ----------
    public function test_auditoria_registra_cambios_y_solo_la_ve_admin(): void
    {
        $this->citaPagada();
        $this->getJson('/api/v1/auditoria')->assertForbidden();

        $this->como('admin');
        $r = $this->getJson('/api/v1/auditoria?entidad=citas')->assertOk();
        $this->assertSame('CREATE', collect($r->json('data'))->last()['accion']);
        $this->assertSame('Recepción Demo', $r->json('data.0.usuario'));
        $this->getJson('/api/v1/auditoria?entidad=pagos')->assertOk()->assertJsonPath('data.0.despues.monto', 300);
    }
}
