<?php

use App\Support\Database\Sql;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

/** Dominio 3: personal, tarifas, horarios, descansos y ausencias. */
return new class extends Migration
{
    public function up(): void
    {
        Schema::create('fisioterapeutas', function (Blueprint $table) {
            $table->id();
            $table->foreignId('persona_id')->unique()->constrained('personas');
            $table->string('numero_colegiado', 30)->nullable()->unique();
            $table->string('titulo', 40)->default('Lic.');
            $table->string('biografia', 1000)->nullable();
            $table->string('foto_url', 500)->nullable();
            $table->boolean('atiende_domicilio')->default(false);
            $table->boolean('acepta_reserva_online')->default(true);
            $table->char('color_agenda', 7)->default('#2E7D32');
            $table->boolean('activo')->default(true);
        });

        Schema::create('fisioterapeuta_especialidad', function (Blueprint $table) {
            $table->foreignId('fisioterapeuta_id')->constrained('fisioterapeutas')->cascadeOnDelete();
            $table->foreignId('especialidad_id')->constrained('especialidades');
            $table->primary(['fisioterapeuta_id', 'especialidad_id']);
        });

        // Qué servicios ofrece cada fisio (filtro del portal)
        Schema::create('fisioterapeuta_servicio', function (Blueprint $table) {
            $table->foreignId('fisioterapeuta_id')->constrained('fisioterapeutas')->cascadeOnDelete();
            $table->foreignId('servicio_id')->constrained('servicios');
            $table->primary(['fisioterapeuta_id', 'servicio_id']);
        });

        // Recargo por elegir a este fisio (RN-16), con historial
        Schema::create('tarifas_eleccion_fisio', function (Blueprint $table) {
            $table->id();
            $table->foreignId('fisioterapeuta_id')->constrained('fisioterapeutas');
            $table->decimal('monto', 10, 2);
            $table->date('vigente_desde');
            $table->date('vigente_hasta')->nullable();
            $table->unique(['fisioterapeuta_id', 'vigente_desde']);
        });
        Sql::check('tarifas_eleccion_fisio', 'chk_tef_monto', 'monto >= 0');
        Sql::check('tarifas_eleccion_fisio', 'chk_tef_vigencia', 'vigente_hasta IS NULL OR vigente_hasta >= vigente_desde');

        // Bloques de trabajo semanales (hora LOCAL). Varios bloques por día permitidos.
        Schema::create('horarios_laborales', function (Blueprint $table) {
            $table->id();
            $table->foreignId('fisioterapeuta_id')->constrained('fisioterapeutas');
            $table->unsignedTinyInteger('dia_semana');
            $table->time('hora_inicio');
            $table->time('hora_fin');
            $table->date('vigente_desde');
            $table->date('vigente_hasta')->nullable();
            $table->index(['fisioterapeuta_id', 'dia_semana']);
        });
        Sql::check('horarios_laborales', 'chk_hl_dia', 'dia_semana BETWEEN 1 AND 7');
        Sql::check('horarios_laborales', 'chk_hl_horas', 'hora_fin > hora_inicio');
        Sql::check('horarios_laborales', 'chk_hl_vigencia', 'vigente_hasta IS NULL OR vigente_hasta >= vigente_desde');

        // Descansos dentro de un bloque (almuerzo, pausa) — RN-19
        Schema::create('descansos', function (Blueprint $table) {
            $table->id();
            $table->foreignId('horario_laboral_id')->constrained('horarios_laborales')->cascadeOnDelete();
            $table->time('hora_inicio');
            $table->time('hora_fin');
            $table->string('descripcion', 60)->default('Almuerzo');
        });
        Sql::check('descansos', 'chk_desc_horas', 'hora_fin > hora_inicio');

        Schema::create('fisioterapeuta_ausencias', function (Blueprint $table) {
            $table->id();
            $table->foreignId('fisioterapeuta_id')->constrained('fisioterapeutas');
            $table->foreignId('tipo_ausencia_id')->constrained('tipos_ausencia');
            $table->dateTime('inicio');                    // UTC
            $table->dateTime('fin');                       // UTC
            $table->string('motivo', 150)->nullable();
            $table->enum('estado', ['SOLICITADA', 'APROBADA', 'RECHAZADA'])->default('APROBADA');
            $table->foreignId('registrado_por')->constrained('usuarios');
            $table->foreignId('aprobado_por')->nullable()->constrained('usuarios');
            $table->timestamp('created_at')->useCurrent();
            $table->index(['fisioterapeuta_id', 'inicio', 'fin']);
        });
        Sql::check('fisioterapeuta_ausencias', 'chk_fa_rango', 'fin > inicio');

        Schema::create('consultorio_bloqueos', function (Blueprint $table) {
            $table->id();
            $table->foreignId('consultorio_id')->constrained('consultorios');
            $table->dateTime('inicio');
            $table->dateTime('fin');
            $table->string('motivo', 150)->nullable();
            $table->foreignId('registrado_por')->constrained('usuarios');
            $table->timestamp('created_at')->useCurrent();
            $table->index(['consultorio_id', 'inicio', 'fin']);
        });
        Sql::check('consultorio_bloqueos', 'chk_cb_rango', 'fin > inicio');
    }

    public function down(): void
    {
        foreach (['consultorio_bloqueos', 'fisioterapeuta_ausencias', 'descansos', 'horarios_laborales',
            'tarifas_eleccion_fisio', 'fisioterapeuta_servicio', 'fisioterapeuta_especialidad', 'fisioterapeutas'] as $t) {
            Schema::dropIfExists($t);
        }
    }
};
