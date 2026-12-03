<?php

namespace Tests\Feature;

use App\Models\Usuario;
use App\Notifications\AvisoCita;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Notification;
use Tests\TestCase;

/** M13 · Correos, avisos en la app, recordatorios y enlaces de confirmar/cancelar */
class NotificacionesTest extends TestCase
{
    private function usuario(string $alias): Usuario
    {
        return Usuario::where('email', "{$alias}@fisioagenda.test")->firstOrFail();
    }

    private function crearCitaRecepcion(string $hora = '2026-12-15 09:00'): array
    {
        $this->como('recepcion');

        return $this->postJson('/api/v1/citas', [
            'pacienteId' => $this->pacienteDemoId(), 'servicioId' => 2, 'modalidad' => 'CLINICA',
            'fisioterapeutaId' => $this->fisioId('ana'), 'inicio' => $this->local($hora),
        ])->assertCreated()->json();
    }

    public function test_al_agendar_se_avisa_al_paciente_y_al_fisio_y_se_programan_recordatorios(): void
    {
        Notification::fake();
        $cita = $this->crearCitaRecepcion();

        Notification::assertSentTo($this->usuario('paciente'), AvisoCita::class,
            fn (AvisoCita $n, array $canales) => $n->tipo === AvisoCita::CITA_CREADA && in_array('mail', $canales) && in_array('database', $canales));
        Notification::assertSentTo($this->usuario('ana'), AvisoCita::class,
            fn (AvisoCita $n, array $canales) => $n->tipo === AvisoCita::CITA_ASIGNADA && ! in_array('mail', $canales));
        Notification::assertNotSentTo($this->usuario('carlos'), AvisoCita::class);

        // 24 h antes (lun 09:00) y 2 h antes (mar 07:00)
        $this->assertSame(2, DB::table('notificaciones')->where(['cita_id' => $cita['id'], 'estado' => 'PENDIENTE'])
            ->whereIn('tipo', ['RECORDATORIO_24H', 'RECORDATORIO_2H'])->count());
        $this->assertDatabaseHas('notificaciones', ['cita_id' => $cita['id'], 'tipo' => 'CITA_CREADA', 'estado' => 'ENVIADO']);
    }

    public function test_recordatorio_fuera_de_horario_se_adelanta_a_las_1930(): void
    {
        Notification::fake();
        $cita = $this->crearCitaRecepcion('2026-12-16 07:00');   // 2 h antes = 05:00 → se adelanta
        $prog = DB::table('notificaciones')->where(['cita_id' => $cita['id'], 'tipo' => 'RECORDATORIO_2H'])->value('programado_para');
        $this->assertSame('2026-12-16 01:30:00', $prog);   // 19:30 del día anterior en Guatemala = 01:30 UTC
    }

    public function test_reserva_en_linea_avisa_hasta_que_se_paga(): void
    {
        Notification::fake();
        $this->como('paciente');
        $r = $this->postJson('/api/v1/portal/reservas', ['servicioId' => 2, 'modalidad' => 'CLINICA', 'fisioterapeutaId' => $this->fisioId('ana'),
            'inicio' => $this->local('2026-12-15 09:00'), 'pago' => 'ONLINE'])->assertCreated()->json();
        Notification::assertNothingSent();

        $this->postJson("/api/v1/portal/ordenes/{$r['orden']['id']}/pagar", ['numero' => '4242424242424242', 'mesVence' => 12, 'anioVence' => 2028, 'cvv' => '123', 'titular' => 'MARIA'])->assertOk();

        Notification::assertSentTo($this->usuario('paciente'), AvisoCita::class,
            fn (AvisoCita $n) => $n->tipo === AvisoCita::PAGO_APROBADO && ($n->extra['ultimos4'] ?? null) === '4242' && str_contains($n->extra['comprobante'], 'signature='));
        Notification::assertSentTo($this->usuario('ana'), AvisoCita::class, fn (AvisoCita $n) => $n->tipo === AvisoCita::CITA_ASIGNADA);
        Notification::assertSentTo($this->usuario('recepcion'), AvisoCita::class, fn (AvisoCita $n) => $n->tipo === AvisoCita::RESERVA_PORTAL);
    }

    public function test_cancelar_avisa_y_anula_los_recordatorios(): void
    {
        Notification::fake();
        $cita = $this->crearCitaRecepcion();
        $this->como('paciente');
        $this->postJson("/api/v1/portal/citas/{$cita['id']}/cancelar")->assertOk();

        Notification::assertSentTo($this->usuario('recepcion'), AvisoCita::class, fn (AvisoCita $n) => $n->tipo === AvisoCita::CITA_CANCELADA);
        $this->assertSame(0, DB::table('notificaciones')->where(['cita_id' => $cita['id'], 'estado' => 'PENDIENTE'])->count());
    }

    public function test_comando_envia_el_recordatorio_con_enlaces_para_confirmar_y_cancelar(): void
    {
        Notification::fake();
        $cita = $this->crearCitaRecepcion();
        $this->travel(61)->minutes();   // pasa la hora del recordatorio de 24 h

        $this->artisan('notificaciones:enviar')->expectsOutputToContain('Recordatorios enviados: 1')->assertSuccessful();

        Notification::assertSentTo($this->usuario('paciente'), AvisoCita::class, function (AvisoCita $n) {
            return $n->tipo === AvisoCita::RECORDATORIO && $n->extra['cuando'] === 'mañana' && str_contains($n->extra['confirmar'], '/c/');
        });
        $this->assertDatabaseHas('notificaciones', ['cita_id' => $cita['id'], 'tipo' => 'RECORDATORIO_24H', 'estado' => 'ENVIADO']);
        $this->assertSame(2, DB::table('cita_tokens')->where('cita_id', $cita['id'])->count());
    }

    public function test_enlace_publico_confirma_una_sola_vez(): void
    {
        Notification::fake();
        $cita = $this->crearCitaRecepcion();
        $enlaces = app(\App\Services\NotificacionService::class)->enlacesPublicos($cita['id'], \Carbon\CarbonImmutable::parse($cita['inicio']));
        $token = basename($enlaces['confirmar']);

        $this->get("/c/{$token}")->assertOk()->assertSee('¿Confirma su asistencia?')->assertSee('Sí, asistiré');
        $this->assertDatabaseHas('citas', ['id' => $cita['id'], 'estado' => 'PROGRAMADA']);   // GET no cambia nada

        $this->post("/c/{$token}")->assertOk()->assertSee('confirmada');
        $this->assertDatabaseHas('citas', ['id' => $cita['id'], 'estado' => 'CONFIRMADA']);
        Notification::assertSentTo($this->usuario('ana'), AvisoCita::class, fn (AvisoCita $n) => $n->tipo === AvisoCita::CITA_CONFIRMADA);

        $this->post("/c/{$token}")->assertOk()->assertSee('ya se utilizó');
        $this->get('/c/token-inexistente')->assertOk()->assertSee('no es válido');
    }

    public function test_enlace_publico_cancela_la_cita(): void
    {
        Notification::fake();
        $cita = $this->crearCitaRecepcion();
        $token = basename(app(\App\Services\NotificacionService::class)->enlacesPublicos($cita['id'], \Carbon\CarbonImmutable::parse($cita['inicio']))['cancelar']);

        $this->post("/c/{$token}")->assertOk()->assertSee('cancelada');
        $this->assertDatabaseHas('citas', ['id' => $cita['id'], 'estado' => 'CANCELADA']);
        $this->assertDatabaseHas('cita_cancelaciones', ['cita_id' => $cita['id'], 'cancelado_por' => 'PACIENTE']);
    }

    public function test_campana_lista_y_marca_como_leidas(): void
    {
        $this->crearCitaRecepcion();   // sin fake: se guarda en la tabla notifications

        $this->como('ana');
        $r = $this->getJson('/api/v1/notificaciones')->assertOk()
            ->assertJsonPath('noLeidas', 1)
            ->assertJsonPath('data.0.tipo', 'CITA_ASIGNADA')
            ->assertJsonPath('data.0.leida', false)
            ->assertJsonPath('canal', 'private-App.Models.Usuario.'.$this->usuario('ana')->id);
        $this->assertStringContainsString('María Ruiz Demo', $r->json('data.0.mensaje'));

        $this->postJson('/api/v1/notificaciones/'.$r->json('data.0.id').'/leer')->assertOk()->assertJsonPath('leida', true);
        $this->getJson('/api/v1/notificaciones')->assertJsonPath('noLeidas', 0);
    }

    public function test_canal_privado_solo_lo_autoriza_su_duenio(): void
    {
        // En pruebas el broadcaster es "null"; se cambia a Reverb y se registran de nuevo los canales
        config(['broadcasting.default' => 'reverb', 'broadcasting.connections.reverb.key' => 'k', 'broadcasting.connections.reverb.secret' => 's', 'broadcasting.connections.reverb.app_id' => 'a']);
        \Illuminate\Support\Facades\Broadcast::forgetDrivers();
        require base_path('routes/channels.php');
        $ana = $this->como('ana');
        $this->postJson('/api/v1/broadcasting/auth', ['socket_id' => '1234.5678', 'channel_name' => "private-App.Models.Usuario.{$ana->id}"])
            ->assertOk()->assertJsonStructure(['auth']);
        $otro = $this->usuario('carlos')->id;
        $this->postJson('/api/v1/broadcasting/auth', ['socket_id' => '1234.5678', 'channel_name' => "private-App.Models.Usuario.{$otro}"])
            ->assertForbidden();
    }
}
