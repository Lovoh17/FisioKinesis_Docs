<?php

namespace Tests\Feature;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Notification;
use Tests\TestCase;

/** Correcciones de los reportes de QA del 04/12/2026 (roles Admin, Recepción y Fisioterapeuta). */
class CorreccionesQaTest extends TestCase
{
    private function citaConOrden(): array
    {
        Notification::fake();
        $this->como('recepcion');
        $cita = $this->postJson('/api/v1/citas', ['pacienteId' => $this->pacienteDemoId(), 'servicioId' => 1, 'modalidad' => 'CLINICA',
            'fisioterapeutaId' => $this->fisioId('ana'), 'inicio' => $this->local('2026-12-15 10:00')])->assertCreated()->json();

        return [$cita, DB::table('orden_detalles')->where('cita_id', $cita['id'])->value('orden_id')];
    }

    // F-01 · Caja: cada orden dice de qué paciente y de qué fecha es, y se puede buscar
    public function test_caja_muestra_paciente_y_fecha_y_busca_por_paciente(): void
    {
        [$cita, $ordenId] = $this->citaConOrden();
        $o = $this->getJson("/api/v1/ordenes/{$ordenId}")->assertOk()->json();
        $this->assertNotEmpty($o['pacienteNombre']);
        $this->assertStringStartsWith('FK-', $o['pacienteCodigo']);
        $this->assertSame($cita['inicio'], $o['citaInicio']);

        $nombre = explode(' ', $o['pacienteNombre'])[0];
        $ids = collect($this->getJson('/api/v1/ordenes?q='.urlencode(mb_strtolower($nombre)))->json('data'))->pluck('id');
        $this->assertContains($ordenId, $ids);
        $this->assertCount(0, $this->getJson('/api/v1/ordenes?q=zzzz-no-existe')->json('data'));
    }

    // F-03 · Pacientes ordenados sin importar tildes
    public function test_pacientes_ordenados_respetando_tildes(): void
    {
        $this->como('recepcion');
        foreach ([['Luis', 'Morales'], ['Elena', 'Méndez'], ['Ana', 'Mejía']] as [$n, $a]) {
            $this->postJson('/api/v1/pacientes', ['nombres' => $n, 'apellidos' => $a, 'telefono' => '5555'])->assertCreated();
        }
        $apellidos = collect($this->getJson('/api/v1/pacientes?q=m')->json('data'))->pluck('apellidos')
            ->filter(fn ($x) => in_array($x, ['Morales', 'Méndez', 'Mejía']))->values()->all();
        $this->assertSame(['Mejía', 'Méndez', 'Morales'], $apellidos);
    }

    // RF-01 / AF-02 · Recargo: tope, confirmación y auditoría; Recepción no puede cambiarlo
    public function test_recargo_tiene_tope_pide_confirmacion_y_se_audita(): void
    {
        $sofia = $this->fisioId('sofia');
        $url = "/api/v1/fisioterapeutas/{$sofia}/tarifas-eleccion";

        $this->como('recepcion');
        $this->postJson($url, ['monto' => 1000, 'vigenteDesde' => '2026-12-14'])->assertStatus(403);

        $this->como('admin');
        $this->postJson($url, ['monto' => 1000, 'vigenteDesde' => '2026-12-14', 'confirmar' => true])->assertStatus(422);
        $this->postJson($url, ['monto' => 200, 'vigenteDesde' => '2026-12-14'])->assertStatus(422);
        $this->postJson($url, ['monto' => 200, 'vigenteDesde' => '2026-12-14', 'confirmar' => true])->assertCreated();
        $this->postJson($url, ['monto' => 40, 'vigenteDesde' => '2026-12-14'])->assertCreated();

        $this->assertDatabaseHas('auditoria', ['entidad' => 'tarifas_eleccion_fisio', 'entidad_id' => $sofia, 'accion' => 'UPDATE']);
    }

    // RC-01 / RC-02 / RC-03 · Permisos de Recepción
    public function test_recepcion_no_entra_a_usuarios_ni_auditoria_ni_ve_datos_clinicos(): void
    {
        $this->como('recepcion');
        $this->getJson('/api/v1/usuarios')->assertStatus(403);
        $this->getJson('/api/v1/auditoria')->assertStatus(403);
        $this->getJson('/api/v1/catalogos/gestion')->assertStatus(403);
        $this->getJson('/api/v1/reportes/ingresos?desde=2026-12-01&hasta=2026-12-14')->assertStatus(403);

        $p = $this->getJson('/api/v1/pacientes/'.$this->pacienteDemoId())->assertOk()->json();
        $this->assertArrayNotHasKey('diagnosticoReferencia', $p);
        $this->assertArrayNotHasKey('condiciones', $p);
    }

    // F-04 / AF-07 / D-02 · Auditoría legible y filtros por usuario y fecha
    public function test_auditoria_muestra_nombres_y_filtra_por_usuario(): void
    {
        $this->citaConOrden();
        $recepcionId = DB::table('usuarios')->where('email', 'recepcion@fisioagenda.test')->value('id');

        $this->como('admin');
        $r = $this->getJson("/api/v1/auditoria?entidad=citas&usuarioId={$recepcionId}")->assertOk()->json();
        $this->assertNotEmpty($r['data']);
        $fila = $r['data'][0];
        $this->assertSame('Cita', $fila['entidadNombre']);
        $this->assertStringContainsString(' · ', $fila['registro']);   // "CÓDIGO · Paciente · fecha"
        $this->assertContains($recepcionId, collect($r['usuarios'])->pluck('id')->all());
        $this->assertSame(0, $this->getJson("/api/v1/auditoria?usuarioId={$recepcionId}&desde=2026-01-01&hasta=2026-01-02")->json('meta.total'));
    }

    // F-05 / AF-05 / AD-02 / AD-03 / RD-04 · Reportes formateados
    public function test_reportes_formatean_enteros_moneda_y_listan_todos_los_fisios(): void
    {
        $this->como('admin');
        $oc = $this->getJson('/api/v1/reportes/ocupacion?desde=2026-12-01&hasta=2026-12-14')->assertOk()->json('tablas.0');
        $this->assertSame(['texto', 'entero', 'horas', 'horas', 'pct'], $oc['formatos']);
        foreach ($oc['filas'] as $f) {
            $this->assertMatchesRegularExpression('/^\d[\d,]*$/', $f[1]);          // citas sin ".0"
            $this->assertMatchesRegularExpression('/^\d[\d,]*\.\d{2} h$/', $f[2]); // horas con 2 decimales
        }

        $ina = $this->getJson('/api/v1/reportes/inasistencias?desde=2026-12-01&hasta=2026-12-14')->json('tablas.0.filas');
        $activos = DB::table('fisioterapeutas')->where('activo', true)->count();
        $this->assertGreaterThanOrEqual($activos, count($ina));

        $ing = $this->getJson('/api/v1/reportes/ingresos?desde=2026-11-01&hasta=2026-12-14')->json('tablas.1');
        $this->assertSame(['Servicio', 'Pagos', 'Sesiones', 'Recargos', 'Total'], $ing['columnas']);
        foreach ($ing['filas'] as $f) {
            $this->assertStringStartsWith('Q ', $f[4]);
        }
    }

    // AD-01 · El PDF se abre en el navegador (inline), no como descarga forzada
    public function test_pdf_del_reporte_se_muestra_inline(): void
    {
        $this->como('admin');
        $url = $this->getJson('/api/v1/reportes/ocupacion/enlace?desde=2026-12-01&hasta=2026-12-14&formato=pdf')->json('url');
        $res = $this->get($url)->assertOk();
        $this->assertStringStartsWith('inline', $res->headers->get('Content-Disposition'));
    }

    // AD-08 · Catálogos: alta, edición y desactivación (solo admin)
    public function test_admin_gestiona_catalogos_simples(): void
    {
        $this->como('admin');
        $this->postJson('/api/v1/catalogos/tecnicas', ['nombre' => 'Vendaje neuromuscular'])->assertCreated();
        $this->postJson('/api/v1/catalogos/tecnicas', ['nombre' => 'Vendaje neuromuscular'])->assertStatus(422);
        $id = DB::table('tecnicas')->where('nombre', 'Vendaje neuromuscular')->value('id');

        $this->patchJson("/api/v1/catalogos/tecnicas/{$id}", ['nombre' => 'Kinesiotape'])->assertOk();
        $this->patchJson("/api/v1/catalogos/tecnicas/{$id}", ['activo' => false])->assertOk();
        $nombres = collect($this->getJson('/api/v1/catalogos')->json('tecnicas'))->pluck('nombre');
        $this->assertNotContains('Kinesiotape', $nombres);

        $this->postJson('/api/v1/catalogos/consultorios', ['nombre' => 'Sala de hidroterapia', 'codigo' => '320'])->assertCreated();
        $enLinea = DB::table('metodos_pago')->where('en_linea', true)->value('codigo');
        $this->patchJson("/api/v1/catalogos/metodos-pago/{$enLinea}", ['activo' => false])->assertStatus(422);
    }

    // AD-05 / RD-02 / AD-06 · Inicio: citas pasadas sin cerrar y "mis citas de hoy" para un fisio que es admin
    public function test_dashboard_avisa_citas_sin_cerrar_y_muestra_mis_citas(): void
    {
        Notification::fake();
        $this->como('recepcion');
        // Lunes 14/12, la hora fija de las pruebas es 08:00: una cita de 07:00 ya terminó
        $this->postJson('/api/v1/citas', ['pacienteId' => $this->pacienteDemoId(), 'servicioId' => 1, 'modalidad' => 'CLINICA',
            'fisioterapeutaId' => $this->fisioId('ana'), 'inicio' => $this->local('2026-12-14 09:00')])->assertCreated();
        $pasada = DB::table('citas')->where('fisioterapeuta_id', $this->fisioId('ana'))->orderByDesc('id')->first();
        DB::table('citas')->where('id', $pasada->id)->update([
            'inicio' => now()->subHours(3)->format('Y-m-d H:i:s'), 'fin' => now()->subHours(2)->format('Y-m-d H:i:s'),
        ]);

        $this->como('ana');
        $r = $this->getJson('/api/v1/dashboard/resumen')->assertOk()->json();
        $this->assertGreaterThanOrEqual(1, $r['porCerrarTotal']);
        $this->assertContains($pasada->id, collect($r['porCerrar'])->pluck('id')->all());
        $this->assertArrayHasKey('misCitasHoy', $r);
    }

    // F-02 · La contraseña demo por defecto coincide con el acceso rápido del login
    public function test_contrasena_demo_es_password(): void
    {
        $this->postJson('/api/v1/auth/login', ['email' => 'recepcion@fisioagenda.test', 'password' => 'password'])->assertOk();
    }
}
