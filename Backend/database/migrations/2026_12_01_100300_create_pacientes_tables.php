<?php

use App\Support\Database\Sql;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

/** Dominio 4: pacientes y expediente. */
return new class extends Migration
{
    public function up(): void
    {
        Schema::create('pacientes', function (Blueprint $table) {
            $table->id();
            $table->foreignId('persona_id')->unique()->constrained('personas');
            $table->char('codigo_expediente', 10)->unique();      // ej. FK-000123
            $table->enum('origen', ['RECEPCION', 'PORTAL']);
            $table->string('medico_referente', 120)->nullable();
            $table->string('diagnostico_referencia', 255)->nullable();
            $table->text('observaciones')->nullable();
            $table->boolean('activo')->default(true);
            $table->timestamps();
        });

        Schema::create('contactos_emergencia', function (Blueprint $table) {
            $table->id();
            $table->foreignId('paciente_id')->constrained('pacientes');
            $table->string('nombre', 120);
            $table->string('parentesco', 40);
            $table->string('telefono', 20);
        });

        // 1FN: una fila por alergia / cirugía / enfermedad / medicamento
        Schema::create('paciente_condiciones', function (Blueprint $table) {
            $table->id();
            $table->foreignId('paciente_id')->constrained('pacientes');
            $table->enum('tipo', ['ALERGIA', 'CIRUGIA', 'ENFERMEDAD_CRONICA', 'MEDICAMENTO', 'LESION_PREVIA', 'OTRO']);
            $table->string('descripcion', 255);
            $table->date('fecha')->nullable();
            $table->boolean('activo')->default(true);
            $table->foreignId('registrado_por')->constrained('usuarios');
            $table->timestamp('created_at')->useCurrent();
            $table->index(['paciente_id', 'tipo']);
        });

        Schema::create('archivos_paciente', function (Blueprint $table) {
            $table->id();
            $table->foreignId('paciente_id')->constrained('pacientes');
            $table->string('nombre_original', 255);
            $table->string('ruta', 500);
            $table->string('mime', 100);
            $table->unsignedInteger('tamano_bytes');
            $table->foreignId('subido_por')->constrained('usuarios');
            $table->timestamp('created_at')->useCurrent();
        });
        Sql::check('archivos_paciente', 'chk_ap_tamano', 'tamano_bytes <= 10485760');

        Schema::create('consentimientos', function (Blueprint $table) {
            $table->id();
            $table->foreignId('paciente_id')->constrained('pacientes');
            $table->enum('tipo', ['PRIVACIDAD', 'TRATAMIENTO', 'TERMINOS_PORTAL']);
            $table->string('version', 10);
            $table->dateTime('aceptado_at')->useCurrent();
            $table->string('ip', 45)->nullable();
            $table->unique(['paciente_id', 'tipo', 'version']);
        });
    }

    public function down(): void
    {
        foreach (['consentimientos', 'archivos_paciente', 'paciente_condiciones', 'contactos_emergencia', 'pacientes'] as $t) {
            Schema::dropIfExists($t);
        }
    }
};
