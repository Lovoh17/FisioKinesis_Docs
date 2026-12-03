<?php

use App\Support\Database\Sql;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

/** Dominio 2: catálogos y configuración. */
return new class extends Migration
{
    public function up(): void
    {
        Schema::create('especialidades', function (Blueprint $table) {
            $table->id();
            $table->string('nombre', 80)->unique();
            $table->boolean('activo')->default(true);
        });

        Schema::create('consultorios', function (Blueprint $table) {
            $table->id();
            $table->string('codigo', 10)->unique();       // 303, 315
            $table->string('nombre', 80);
            $table->boolean('activo')->default(true);
        });

        Schema::create('modalidades', function (Blueprint $table) {
            $table->string('codigo', 15)->primary();      // CLINICA, DOMICILIO, HOSPITAL
            $table->string('nombre', 40);
            $table->unsignedSmallInteger('buffer_min')->default(0);   // RN-04
            $table->boolean('requiere_consultorio');
            $table->boolean('requiere_direccion');
        });

        Schema::create('servicios', function (Blueprint $table) {
            $table->id();
            $table->string('nombre', 100)->unique();
            $table->string('descripcion', 500)->nullable();
            $table->unsignedSmallInteger('duracion_min');
            $table->boolean('reservable_online')->default(true);
            $table->boolean('activo')->default(true);
        });
        Sql::check('servicios', 'chk_serv_duracion', 'duracion_min BETWEEN 15 AND 240 AND duracion_min % 15 = 0');

        // 1FN: antes era una columna SET
        Schema::create('servicio_modalidad', function (Blueprint $table) {
            $table->foreignId('servicio_id')->constrained('servicios');
            $table->string('modalidad', 15);
            $table->primary(['servicio_id', 'modalidad']);
            $table->foreign('modalidad')->references('codigo')->on('modalidades');
        });

        // Historial de precios por servicio y modalidad (GTQ)
        Schema::create('servicio_precios', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('servicio_id');
            $table->string('modalidad', 15);
            $table->decimal('precio', 10, 2);
            $table->date('vigente_desde');
            $table->date('vigente_hasta')->nullable();

            $table->foreign(['servicio_id', 'modalidad'])->references(['servicio_id', 'modalidad'])->on('servicio_modalidad');
            $table->unique(['servicio_id', 'modalidad', 'vigente_desde']);
        });
        Sql::check('servicio_precios', 'chk_sp_precio', 'precio >= 0');
        Sql::check('servicio_precios', 'chk_sp_vigencia', 'vigente_hasta IS NULL OR vigente_hasta >= vigente_desde');

        Schema::create('tecnicas', function (Blueprint $table) {
            $table->id();
            $table->string('nombre', 100)->unique();
            $table->boolean('activo')->default(true);
        });

        Schema::create('centros_hospitalarios', function (Blueprint $table) {
            $table->id();
            $table->string('nombre', 120)->unique();
            $table->string('direccion', 200);
            $table->foreignId('municipio_id')->constrained('municipios');
            $table->boolean('activo')->default(true);
        });

        Schema::create('metodos_pago', function (Blueprint $table) {
            $table->string('codigo', 20)->primary();      // EFECTIVO, TARJETA_POS, TRANSFERENCIA, TARJETA_ONLINE
            $table->string('nombre', 60);
            $table->boolean('en_linea')->default(false);
            $table->boolean('activo')->default(true);
        });

        Schema::create('estados_cita', function (Blueprint $table) {
            $table->string('codigo', 20)->primary();
            $table->string('nombre', 40);
            $table->boolean('es_final');
            $table->boolean('ocupa_agenda');              // cuenta para traslapes
            $table->char('color', 7);
            $table->unsignedTinyInteger('orden');
        });

        // Máquina de estados como datos (RN-10)
        Schema::create('transiciones_estado_cita', function (Blueprint $table) {
            $table->string('desde', 20);
            $table->string('hasta', 20);
            $table->primary(['desde', 'hasta']);
            $table->foreign('desde')->references('codigo')->on('estados_cita');
            $table->foreign('hasta')->references('codigo')->on('estados_cita');
        });

        Schema::create('motivos_cancelacion', function (Blueprint $table) {
            $table->id();
            $table->string('nombre', 100)->unique();
            $table->enum('aplica_a', ['PACIENTE', 'CLINICA', 'AMBOS'])->default('AMBOS');
        });

        Schema::create('tipos_ausencia', function (Blueprint $table) {
            $table->id();
            $table->string('nombre', 60)->unique();
        });

        Schema::create('configuracion', function (Blueprint $table) {
            $table->string('clave', 60)->primary();
            $table->string('valor', 255);
            $table->enum('tipo', ['INT', 'DECIMAL', 'BOOL', 'STRING', 'JSON'])->default('STRING');
            $table->string('descripcion', 255)->nullable();
        });

        Schema::create('feriados', function (Blueprint $table) {
            $table->date('fecha')->primary();
            $table->string('nombre', 100);
            $table->boolean('cierra_clinica')->default(true);
        });

        // Horario de apertura (hora local). Día ausente = cerrado.
        Schema::create('horarios_clinica', function (Blueprint $table) {
            $table->unsignedTinyInteger('dia_semana')->primary();   // 1 = lunes … 7 = domingo
            $table->time('abre');
            $table->time('cierra');
        });
        Sql::check('horarios_clinica', 'chk_hc_dia', 'dia_semana BETWEEN 1 AND 7');
        Sql::check('horarios_clinica', 'chk_hc_horas', 'cierra > abre');
    }

    public function down(): void
    {
        foreach (['horarios_clinica', 'feriados', 'configuracion', 'tipos_ausencia', 'motivos_cancelacion',
            'transiciones_estado_cita', 'estados_cita', 'metodos_pago', 'centros_hospitalarios', 'tecnicas',
            'servicio_precios', 'servicio_modalidad', 'servicios', 'modalidades', 'consultorios', 'especialidades'] as $t) {
            Schema::dropIfExists($t);
        }
    }
};
