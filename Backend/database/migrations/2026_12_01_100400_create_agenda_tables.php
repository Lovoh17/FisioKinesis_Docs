<?php

use App\Support\Database\Sql;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

/** Dominio 5: planes de tratamiento y agenda. */
return new class extends Migration
{
    public function up(): void
    {
        Schema::create('planes_tratamiento', function (Blueprint $table) {
            $table->id();
            $table->foreignId('paciente_id')->constrained('pacientes');
            $table->foreignId('fisioterapeuta_id')->constrained('fisioterapeutas');
            $table->string('diagnostico', 255);
            $table->string('objetivo', 255)->nullable();
            $table->unsignedSmallInteger('sesiones_prescritas');   // realizadas → v_plan_progreso
            $table->enum('estado', ['ACTIVO', 'COMPLETADO', 'ABANDONADO', 'DERIVADO'])->default('ACTIVO');
            $table->date('fecha_inicio');
            $table->date('fecha_cierre')->nullable();
            $table->string('motivo_cierre', 255)->nullable();
            $table->timestamps();
            $table->index(['paciente_id', 'estado']);
        });
        Sql::check('planes_tratamiento', 'chk_plan_sesiones', 'sesiones_prescritas BETWEEN 1 AND 100');
        Sql::check('planes_tratamiento', 'chk_plan_fechas', 'fecha_cierre IS NULL OR fecha_cierre >= fecha_inicio');

        Schema::create('citas', function (Blueprint $table) {
            $table->id();
            $table->char('codigo_reserva', 8)->unique();           // visible al paciente (QR / check-in)
            $table->foreignId('paciente_id')->constrained('pacientes');
            $table->foreignId('fisioterapeuta_id')->constrained('fisioterapeutas');
            $table->unsignedBigInteger('servicio_id');
            $table->string('modalidad', 15);
            $table->foreignId('plan_id')->nullable()->constrained('planes_tratamiento');
            $table->foreignId('consultorio_id')->nullable()->constrained('consultorios');               // CLINICA
            $table->foreignId('direccion_id')->nullable()->constrained('direcciones');                 // DOMICILIO
            $table->foreignId('centro_hospitalario_id')->nullable()->constrained('centros_hospitalarios'); // HOSPITAL
            $table->string('habitacion', 20)->nullable();
            $table->dateTime('inicio');                             // UTC
            $table->dateTime('fin');                                // UTC
            $table->unsignedSmallInteger('buffer_antes_min')->default(0);   // snapshot de modalidades.buffer_min
            $table->unsignedSmallInteger('buffer_despues_min')->default(0);
            $table->dateTime('bloqueo_inicio')->storedAs(Sql::expr([
                'sqlite' => "datetime(inicio, '-' || buffer_antes_min || ' minutes')",
                'mysql' => 'inicio - INTERVAL buffer_antes_min MINUTE',
            ]));
            $table->dateTime('bloqueo_fin')->storedAs(Sql::expr([
                'sqlite' => "datetime(fin, '+' || buffer_despues_min || ' minutes')",
                'mysql' => 'fin + INTERVAL buffer_despues_min MINUTE',
            ]));
            $table->string('estado', 20)->default('PROGRAMADA');
            $table->enum('canal_reserva', ['RECEPCION', 'PORTAL']);
            $table->boolean('fisio_elegido')->default(false);       // genera recargo (RN-16)
            $table->dateTime('reserva_expira_en')->nullable();      // retención de pago (RN-15)
            $table->foreignId('cita_origen_id')->nullable()->constrained('citas');
            $table->string('notas', 500)->nullable();
            $table->foreignId('creado_por')->constrained('usuarios');
            $table->unsignedInteger('version')->default(1);         // bloqueo optimista
            $table->timestamps();

            $table->foreign(['servicio_id', 'modalidad'], 'fk_cita_servicio_modalidad')
                ->references(['servicio_id', 'modalidad'])->on('servicio_modalidad');
            $table->foreign('estado')->references('codigo')->on('estados_cita');

            $table->index(['fisioterapeuta_id', 'bloqueo_inicio', 'bloqueo_fin'], 'idx_cita_fisio_bloqueo');
            $table->index(['consultorio_id', 'inicio', 'fin'], 'idx_cita_cons_rango');
            $table->index(['paciente_id', 'inicio'], 'idx_cita_pac_inicio');
            $table->index(['estado', 'inicio'], 'idx_cita_estado_inicio');
        });
        Sql::check('citas', 'chk_cita_rango', 'fin > inicio');
        // RN-05: cada modalidad exige exactamente su lugar
        Sql::check('citas', 'chk_cita_lugar',
            "(modalidad = 'CLINICA'   AND consultorio_id IS NOT NULL AND direccion_id IS NULL     AND centro_hospitalario_id IS NULL) OR ".
            "(modalidad = 'DOMICILIO' AND consultorio_id IS NULL     AND direccion_id IS NOT NULL AND centro_hospitalario_id IS NULL) OR ".
            "(modalidad = 'HOSPITAL'  AND consultorio_id IS NULL     AND direccion_id IS NULL     AND centro_hospitalario_id IS NOT NULL)");
        Sql::check('citas', 'chk_cita_retencion', "estado <> 'PENDIENTE_PAGO' OR reserva_expira_en IS NOT NULL");

        // 1:1 opcional — solo citas canceladas
        Schema::create('cita_cancelaciones', function (Blueprint $table) {
            $table->foreignId('cita_id')->primary()->constrained('citas');
            $table->foreignId('motivo_id')->constrained('motivos_cancelacion');
            $table->string('detalle', 255)->nullable();
            $table->enum('cancelado_por', ['PACIENTE', 'CLINICA']);
            $table->boolean('es_tardia')->default(false);           // RN-06
            $table->foreignId('usuario_id')->nullable()->constrained('usuarios');
            $table->timestamp('created_at')->useCurrent();
        });

        // 1:1 opcional — solo citas con llegada
        Schema::create('cita_asistencias', function (Blueprint $table) {
            $table->foreignId('cita_id')->primary()->constrained('citas');
            $table->dateTime('check_in_at');
            $table->dateTime('inicio_real')->nullable();
            $table->dateTime('fin_real')->nullable();
            $table->foreignId('registrado_por')->constrained('usuarios');
        });
        Sql::check('cita_asistencias', 'chk_ca_tiempos', 'fin_real IS NULL OR inicio_real IS NULL OR fin_real >= inicio_real');

        Schema::create('cita_historial', function (Blueprint $table) {
            $table->id();
            $table->foreignId('cita_id')->constrained('citas');
            $table->string('estado_anterior', 20)->nullable();
            $table->string('estado_nuevo', 20);
            $table->foreignId('usuario_id')->nullable()->constrained('usuarios');   // NULL = sistema
            $table->string('comentario', 255)->nullable();
            $table->timestamp('created_at')->useCurrent();

            $table->foreign('estado_anterior')->references('codigo')->on('estados_cita');
            $table->foreign('estado_nuevo')->references('codigo')->on('estados_cita');
        });

        Schema::create('lista_espera', function (Blueprint $table) {
            $table->id();
            $table->foreignId('paciente_id')->constrained('pacientes');
            $table->unsignedBigInteger('servicio_id');
            $table->string('modalidad', 15);
            $table->foreignId('fisioterapeuta_id')->nullable()->constrained('fisioterapeutas');   // NULL = cualquiera
            $table->date('fecha_desde');
            $table->date('fecha_hasta');
            $table->enum('franja', ['MANANA', 'TARDE', 'CUALQUIERA'])->default('CUALQUIERA');
            $table->enum('estado', ['ACTIVA', 'NOTIFICADA', 'ATENDIDA', 'CANCELADA'])->default('ACTIVA');
            $table->timestamp('created_at')->useCurrent();

            $table->foreign(['servicio_id', 'modalidad'], 'fk_le_servicio_modalidad')
                ->references(['servicio_id', 'modalidad'])->on('servicio_modalidad');
            $table->index(['estado', 'fecha_desde']);
        });
        Sql::check('lista_espera', 'chk_le_fechas', 'fecha_hasta >= fecha_desde');
    }

    public function down(): void
    {
        foreach (['lista_espera', 'cita_historial', 'cita_asistencias', 'cita_cancelaciones', 'citas', 'planes_tratamiento'] as $t) {
            Schema::dropIfExists($t);
        }
    }
};
