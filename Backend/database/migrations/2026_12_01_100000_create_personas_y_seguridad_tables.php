<?php

use App\Support\Database\Sql;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

/** Dominio 1: personas, seguridad y geografía. */
return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tipos_documento', function (Blueprint $table) {
            $table->string('codigo', 15)->primary();      // DPI, PASAPORTE, CUI_MENOR
            $table->string('nombre', 60);
        });

        // Supertipo: datos personales de pacientes, fisioterapeutas y usuarios
        Schema::create('personas', function (Blueprint $table) {
            $table->id();
            $table->string('nombres', 80);
            $table->string('apellidos', 80);
            $table->string('tipo_documento', 15)->nullable();
            $table->string('numero_documento', 30)->nullable();
            $table->date('fecha_nacimiento')->nullable();
            $table->enum('sexo', ['F', 'M', 'X'])->nullable();
            $table->timestamps();
            $table->softDeletes();

            $table->foreign('tipo_documento')->references('codigo')->on('tipos_documento');
            $table->unique(['tipo_documento', 'numero_documento']);
            $table->index(['apellidos', 'nombres']);
            if (! Sql::isSqlite()) {
                $table->fullText(['nombres', 'apellidos']);
            }
        });
        Sql::check('personas', 'chk_persona_doc', '(tipo_documento IS NULL) = (numero_documento IS NULL)');

        Schema::create('persona_contactos', function (Blueprint $table) {
            $table->id();
            $table->foreignId('persona_id')->constrained('personas');
            $table->enum('tipo', ['MOVIL', 'FIJO', 'EMAIL']);
            $table->string('valor', 120);
            $table->boolean('es_whatsapp')->default(false);
            $table->boolean('es_principal')->default(false);
            // Un solo contacto principal por persona y tipo (los NULL no chocan en UNIQUE)
            $table->string('principal_unico', 40)->nullable()->storedAs(Sql::expr([
                'sqlite' => "CASE WHEN es_principal THEN persona_id || ':' || tipo END",
                'mysql' => "IF(es_principal, CONCAT(persona_id, ':', tipo), NULL)",
            ]));

            $table->unique(['persona_id', 'tipo', 'valor']);
            $table->unique('principal_unico');
            $table->index('valor');
        });
        Sql::check('persona_contactos', 'chk_contacto_wa', "es_whatsapp = 0 OR tipo = 'MOVIL'");

        Schema::create('roles', function (Blueprint $table) {
            $table->string('codigo', 20)->primary();      // ADMIN, RECEPCION, FISIOTERAPEUTA, PACIENTE
            $table->string('nombre', 60);
        });

        // Credenciales. El email aquí es el de LOGIN; los de contacto van en persona_contactos.
        Schema::create('usuarios', function (Blueprint $table) {
            $table->id();
            $table->foreignId('persona_id')->unique()->constrained('personas');
            $table->string('email', 120)->unique();
            $table->string('password_hash');
            $table->dateTime('email_verificado_at')->nullable();
            $table->boolean('activo')->default(true);
            $table->unsignedTinyInteger('intentos_fallidos')->default(0);
            $table->dateTime('bloqueado_hasta')->nullable();
            $table->dateTime('ultimo_login_at')->nullable();
            $table->timestamps();
        });

        Schema::create('usuario_rol', function (Blueprint $table) {
            $table->foreignId('usuario_id')->constrained('usuarios')->cascadeOnDelete();
            $table->string('rol', 20);
            $table->dateTime('asignado_at')->useCurrent();

            $table->primary(['usuario_id', 'rol']);
            $table->foreign('rol')->references('codigo')->on('roles');
        });

        Schema::create('dispositivos_push', function (Blueprint $table) {
            $table->id();
            $table->foreignId('usuario_id')->constrained('usuarios')->cascadeOnDelete();
            $table->string('token')->unique();
            $table->enum('plataforma', ['ANDROID', 'IOS', 'WEB']);
            $table->timestamp('updated_at')->useCurrent();
        });

        Schema::create('departamentos', function (Blueprint $table) {
            $table->id();
            $table->string('nombre', 60)->unique();
        });

        Schema::create('municipios', function (Blueprint $table) {
            $table->id();
            $table->foreignId('departamento_id')->constrained('departamentos');
            $table->string('nombre', 80);
            $table->unique(['departamento_id', 'nombre']);
        });

        Schema::create('direcciones', function (Blueprint $table) {
            $table->id();
            $table->foreignId('persona_id')->constrained('personas');
            $table->string('alias', 40)->default('Casa');
            $table->string('linea1', 200);
            $table->string('referencia', 200)->nullable();
            $table->unsignedTinyInteger('zona')->nullable();
            $table->foreignId('municipio_id')->constrained('municipios');
            $table->decimal('latitud', 9, 6)->nullable();
            $table->decimal('longitud', 9, 6)->nullable();
            $table->boolean('es_principal')->default(false);
            $table->boolean('activo')->default(true);
            $table->timestamp('created_at')->useCurrent();
        });
        Sql::check('direcciones', 'chk_dir_zona', 'zona IS NULL OR zona BETWEEN 1 AND 25');
    }

    public function down(): void
    {
        foreach (['direcciones', 'municipios', 'departamentos', 'dispositivos_push', 'usuario_rol',
            'usuarios', 'roles', 'persona_contactos', 'personas', 'tipos_documento'] as $t) {
            Schema::dropIfExists($t);
        }
    }
};
