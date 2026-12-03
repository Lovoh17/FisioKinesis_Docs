<?php

namespace Tests\Feature;

use Tests\TestCase;

/** M01 · Autenticación */
class AuthTest extends TestCase
{
    private function password(): string
    {
        return env('SEED_PASSWORD') ?: 'FisioDemo2026!';
    }

    public function test_login_correcto_devuelve_par_de_tokens_y_roles(): void
    {
        $r = $this->postJson('/api/v1/auth/login', ['email' => 'ana@fisioagenda.test', 'password' => $this->password()]);

        $r->assertOk()
            ->assertJsonStructure(['accessToken', 'refreshToken', 'expiresIn', 'usuario' => ['id', 'nombre', 'roles', 'fisioterapeutaId']])
            ->assertJsonPath('expiresIn', 900);
        $this->assertEqualsCanonicalizing(['ADMIN', 'FISIOTERAPEUTA'], $r->json('usuario.roles'));
        $this->assertDatabaseHas('auditoria', ['accion' => 'LOGIN', 'entidad' => 'usuarios']);
    }

    public function test_login_incorrecto_responde_401_con_formato_de_error(): void
    {
        $this->postJson('/api/v1/auth/login', ['email' => 'ana@fisioagenda.test', 'password' => 'mala'])
            ->assertStatus(401)
            ->assertJsonPath('error.code', 'CREDENCIALES_INVALIDAS');
    }

    public function test_cinco_intentos_fallidos_bloquean_la_cuenta(): void
    {
        for ($i = 0; $i < 5; $i++) {
            $this->postJson('/api/v1/auth/login', ['email' => 'carlos@fisioagenda.test', 'password' => 'mala']);
        }

        $this->postJson('/api/v1/auth/login', ['email' => 'carlos@fisioagenda.test', 'password' => $this->password()])
            ->assertStatus(423)
            ->assertJsonPath('error.code', 'CUENTA_BLOQUEADA');
    }

    public function test_validacion_usa_el_formato_estandar(): void
    {
        $this->postJson('/api/v1/auth/login', [])
            ->assertStatus(422)
            ->assertJsonPath('error.code', 'VALIDACION')
            ->assertJsonStructure(['error' => ['details' => ['email', 'password']]]);
    }

    public function test_token_de_acceso_sirve_y_el_de_refresco_no(): void
    {
        $t = $this->postJson('/api/v1/auth/login', ['email' => 'admin@fisioagenda.test', 'password' => $this->password()])->json();

        $this->withToken($t['accessToken'])->getJson('/api/v1/me')->assertOk()->assertJsonPath('email', 'admin@fisioagenda.test');

        $this->app['auth']->forgetGuards();
        $this->withToken($t['refreshToken'])->getJson('/api/v1/me')->assertStatus(401);
    }

    public function test_refresh_rota_el_token_y_el_viejo_ya_no_sirve(): void
    {
        $t = $this->postJson('/api/v1/auth/login', ['email' => 'admin@fisioagenda.test', 'password' => $this->password()])->json();

        $nuevo = $this->postJson('/api/v1/auth/refresh', ['refreshToken' => $t['refreshToken']]);
        $nuevo->assertOk()->assertJsonStructure(['accessToken', 'refreshToken']);
        $this->assertNotSame($t['refreshToken'], $nuevo->json('refreshToken'));

        $this->postJson('/api/v1/auth/refresh', ['refreshToken' => $t['refreshToken']])
            ->assertStatus(401)->assertJsonPath('error.code', 'TOKEN_INVALIDO');
    }

    public function test_el_token_de_acceso_vence_a_los_15_minutos(): void
    {
        $t = $this->postJson('/api/v1/auth/login', ['email' => 'admin@fisioagenda.test', 'password' => $this->password()])->json();

        $this->travel(16)->minutes();
        $this->withToken($t['accessToken'])->getJson('/api/v1/me')->assertStatus(401);
    }

    public function test_registro_de_paciente_crea_persona_usuario_paciente_y_consentimientos(): void
    {
        $r = $this->postJson('/api/v1/auth/registro', [
            'nombres' => 'Luis', 'apellidos' => 'Gómez Prueba', 'email' => 'luis@correo.test',
            'password' => 'secreto123', 'password_confirmation' => 'secreto123', 'telefono' => '5555-1234',
            'aceptaPrivacidad' => true, 'aceptaTerminos' => true,
        ]);

        $r->assertCreated()->assertJsonPath('usuario.roles', ['PACIENTE']);
        $pacienteId = $r->json('usuario.pacienteId');
        $this->assertNotNull($pacienteId);
        $this->assertDatabaseHas('pacientes', ['id' => $pacienteId, 'origen' => 'PORTAL', 'codigo_expediente' => sprintf('FK-%06d', $pacienteId)]);
        $this->assertDatabaseCount('consentimientos', 4);   // 2 del paciente demo + 2 nuevos
        $this->assertDatabaseHas('persona_contactos', ['valor' => '5555-1234', 'tipo' => 'MOVIL', 'es_principal' => 1]);
    }

    public function test_registro_exige_aceptar_privacidad_y_email_unico(): void
    {
        $this->postJson('/api/v1/auth/registro', [
            'nombres' => 'X', 'apellidos' => 'Y', 'email' => 'paciente@fisioagenda.test',
            'password' => 'secreto123', 'password_confirmation' => 'secreto123', 'telefono' => '1',
            'aceptaTerminos' => true,
        ])->assertStatus(422)->assertJsonStructure(['error' => ['details' => ['email', 'aceptaPrivacidad']]]);
    }

    public function test_logout_revoca_los_tokens(): void
    {
        $t = $this->postJson('/api/v1/auth/login', ['email' => 'admin@fisioagenda.test', 'password' => $this->password()])->json();

        $this->withToken($t['accessToken'])->postJson('/api/v1/auth/logout')->assertOk();
        $this->app['auth']->forgetGuards();

        $this->withToken($t['accessToken'])->getJson('/api/v1/me')->assertStatus(401);
        $this->postJson('/api/v1/auth/refresh', ['refreshToken' => $t['refreshToken']])->assertStatus(401);
    }
}
