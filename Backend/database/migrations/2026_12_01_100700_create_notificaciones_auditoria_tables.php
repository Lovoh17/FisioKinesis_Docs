<?php

use App\Support\Database\Sql;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

/** Dominios 8 y 9: notificaciones, enlaces, satisfacción y auditoría. */
return new class extends Migration
{
    public function up(): void
    {
        Schema::create('notificaciones', function (Blueprint $table) {
            $table->id();
            $table->foreignId('persona_id')->constrained('personas');           // destinatario
            $table->foreignId('cita_id')->nullable()->constrained('citas');
            $table->enum('tipo', ['RECORDATORIO_24H', 'RECORDATORIO_2H', 'CITA_CREADA', 'CITA_CAMBIADA',
                'CITA_CANCELADA', 'PAGO_APROBADO', 'PAGO_RECHAZADO', 'LISTA_ESPERA', 'ENCUESTA']);
            $table->enum('canal', ['EMAIL', 'PUSH', 'WHATSAPP', 'SMS']);
            $table->dateTime('programado_para');                                 // UTC
            $table->enum('estado', ['PENDIENTE', 'ENVIADO', 'FALLIDO', 'CANCELADO'])->default('PENDIENTE');
            $table->unsignedTinyInteger('intentos')->default(0);
            $table->dateTime('enviado_at')->nullable();
            $table->string('error', 500)->nullable();
            $table->index(['estado', 'programado_para']);
        });

        // Enlaces de un solo uso (confirmar / cancelar / encuesta)
        Schema::create('cita_tokens', function (Blueprint $table) {
            $table->char('token', 43)->primary();
            $table->foreignId('cita_id')->constrained('citas');
            $table->enum('accion', ['CONFIRMAR', 'CANCELAR', 'ENCUESTA']);
            $table->dateTime('expira_en');
            $table->dateTime('usado_at')->nullable();
            $table->index('cita_id');
        });

        Schema::create('encuestas_satisfaccion', function (Blueprint $table) {
            $table->id();
            $table->foreignId('cita_id')->unique()->constrained('citas');
            $table->unsignedTinyInteger('puntuacion');                           // 1–5
            $table->unsignedTinyInteger('recomendaria')->nullable();             // NPS 0–10
            $table->text('comentario')->nullable();
            $table->dateTime('respondida_at')->useCurrent();
        });
        Sql::check('encuestas_satisfaccion', 'chk_enc_puntuacion', 'puntuacion BETWEEN 1 AND 5');
        Sql::check('encuestas_satisfaccion', 'chk_enc_nps', 'recomendaria IS NULL OR recomendaria BETWEEN 0 AND 10');

        Schema::create('auditoria', function (Blueprint $table) {
            $table->id();
            $table->foreignId('usuario_id')->nullable()->constrained('usuarios');
            $table->enum('accion', ['CREATE', 'UPDATE', 'DELETE', 'READ', 'LOGIN', 'LOGIN_FAIL', 'LOGOUT']);
            $table->string('entidad', 50);
            $table->unsignedBigInteger('entidad_id')->nullable();
            $table->json('datos_antes')->nullable();
            $table->json('datos_despues')->nullable();
            $table->string('ip', 45)->nullable();
            $table->string('user_agent', 255)->nullable();
            $table->timestamp('created_at')->useCurrent();
            $table->index(['entidad', 'entidad_id']);
            $table->index('created_at');
        });
    }

    public function down(): void
    {
        foreach (['auditoria', 'encuestas_satisfaccion', 'cita_tokens', 'notificaciones'] as $t) {
            Schema::dropIfExists($t);
        }
    }
};
