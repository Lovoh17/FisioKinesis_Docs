<?php

use App\Support\Database\Sql;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

/** Dominio 6: registro clínico. */
return new class extends Migration
{
    public function up(): void
    {
        // Sin plan_id ni fisioterapeuta_id: se obtienen de la cita (3FN)
        Schema::create('notas_evolucion', function (Blueprint $table) {
            $table->id();
            $table->foreignId('cita_id')->unique()->constrained('citas');
            $table->unsignedTinyInteger('eva_inicial')->nullable();
            $table->unsignedTinyInteger('eva_final')->nullable();
            $table->text('observaciones')->nullable();
            $table->text('indicaciones')->nullable();
            $table->dateTime('bloqueada_at')->nullable();           // RN-13
            $table->timestamps();
        });
        Sql::check('notas_evolucion', 'chk_ne_eva', '(eva_inicial IS NULL OR eva_inicial BETWEEN 0 AND 10) AND (eva_final IS NULL OR eva_final BETWEEN 0 AND 10)');

        Schema::create('nota_tecnica', function (Blueprint $table) {
            $table->foreignId('nota_id')->constrained('notas_evolucion')->cascadeOnDelete();
            $table->foreignId('tecnica_id')->constrained('tecnicas');
            $table->primary(['nota_id', 'tecnica_id']);
        });

        Schema::create('notas_adendum', function (Blueprint $table) {
            $table->id();
            $table->foreignId('nota_id')->constrained('notas_evolucion');
            $table->text('texto');
            $table->foreignId('autor_id')->constrained('usuarios');
            $table->timestamp('created_at')->useCurrent();
        });

        Schema::create('ejercicios', function (Blueprint $table) {
            $table->id();
            $table->string('nombre', 100)->unique();
            $table->text('descripcion')->nullable();
            $table->string('video_url', 500)->nullable();
            $table->string('imagen_url', 500)->nullable();
            $table->boolean('activo')->default(true);
        });

        Schema::create('nota_ejercicios', function (Blueprint $table) {
            $table->foreignId('nota_id')->constrained('notas_evolucion')->cascadeOnDelete();
            $table->foreignId('ejercicio_id')->constrained('ejercicios');
            $table->unsignedTinyInteger('series')->nullable();
            $table->unsignedTinyInteger('repeticiones')->nullable();
            $table->string('frecuencia', 60)->nullable();            // "2 veces al día"
            $table->string('indicaciones', 255)->nullable();
            $table->primary(['nota_id', 'ejercicio_id']);
        });
    }

    public function down(): void
    {
        foreach (['nota_ejercicios', 'ejercicios', 'notas_adendum', 'nota_tecnica', 'notas_evolucion'] as $t) {
            Schema::dropIfExists($t);
        }
    }
};
