<?php

use App\Support\Database\Sql;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

/** Dominio 7: paquetes, órdenes, pagos y pago en línea SIMULADO. */
return new class extends Migration
{
    public function up(): void
    {
        // Catálogo de paquetes (producto)
        Schema::create('paquetes', function (Blueprint $table) {
            $table->id();
            $table->string('nombre', 100)->unique();
            $table->foreignId('servicio_id')->constrained('servicios');
            $table->unsignedSmallInteger('sesiones');
            $table->decimal('precio', 10, 2);
            $table->unsignedSmallInteger('vigencia_dias')->default(90);
            $table->boolean('vendible_online')->default(true);
            $table->boolean('activo')->default(true);
        });
        Sql::check('paquetes', 'chk_paq_sesiones', 'sesiones > 0');
        Sql::check('paquetes', 'chk_paq_precio', 'precio >= 0');

        // Compra (sesiones_compradas = snapshot del catálogo)
        Schema::create('paquetes_paciente', function (Blueprint $table) {
            $table->id();
            $table->foreignId('paquete_id')->constrained('paquetes');
            $table->foreignId('paciente_id')->constrained('pacientes');
            $table->unsignedSmallInteger('sesiones_compradas');
            $table->date('fecha_compra');
            $table->date('vence_en');
            $table->enum('estado', ['ACTIVO', 'VENCIDO', 'ANULADO'])->default('ACTIVO');
            $table->index(['paciente_id', 'estado']);
        });
        Sql::check('paquetes_paciente', 'chk_pp_fechas', 'vence_en >= fecha_compra');

        // Cada sesión consumida (las usadas se CUENTAN, no se guardan)
        Schema::create('paquete_consumos', function (Blueprint $table) {
            $table->id();
            $table->foreignId('paquete_paciente_id')->constrained('paquetes_paciente');
            $table->foreignId('cita_id')->unique()->constrained('citas');
            $table->timestamp('created_at')->useCurrent();
        });

        // Lo que el paciente debe (el total se calcula en v_orden_saldo)
        Schema::create('ordenes', function (Blueprint $table) {
            $table->id();
            $table->string('numero', 20)->unique();                 // ORD-2026-000123
            $table->foreignId('paciente_id')->constrained('pacientes');
            $table->enum('estado', ['ABIERTA', 'ANULADA', 'EXPIRADA'])->default('ABIERTA');
            $table->enum('canal', ['RECEPCION', 'PORTAL']);
            $table->foreignId('creado_por')->constrained('usuarios');
            $table->timestamps();
            $table->index(['paciente_id', 'estado']);
        });

        Schema::create('orden_detalles', function (Blueprint $table) {
            $table->id();
            $table->foreignId('orden_id')->constrained('ordenes');
            $table->enum('concepto', ['SESION', 'RECARGO_ELECCION_FISIO', 'PAQUETE', 'DESCUENTO']);
            $table->foreignId('cita_id')->nullable()->constrained('citas');
            $table->foreignId('paquete_paciente_id')->nullable()->constrained('paquetes_paciente');
            $table->string('descripcion', 150);
            $table->smallInteger('cantidad')->default(1);
            $table->decimal('precio_unitario', 10, 2);              // snapshot del precio vigente (RN-22)
            $table->unique(['cita_id', 'concepto']);                // no cobrar dos veces lo mismo
            $table->index('orden_id');
        });
        Sql::check('orden_detalles', 'chk_od_cantidad', 'cantidad > 0');
        Sql::check('orden_detalles', 'chk_od_concepto',
            "(concepto IN ('SESION','RECARGO_ELECCION_FISIO') AND cita_id IS NOT NULL AND paquete_paciente_id IS NULL AND precio_unitario >= 0) OR ".
            "(concepto = 'PAQUETE' AND paquete_paciente_id IS NOT NULL AND cita_id IS NULL AND precio_unitario >= 0) OR ".
            "(concepto = 'DESCUENTO' AND precio_unitario < 0)");

        Schema::create('pagos', function (Blueprint $table) {
            $table->id();
            $table->foreignId('orden_id')->constrained('ordenes');
            $table->string('metodo', 20);
            $table->decimal('monto', 10, 2);
            $table->enum('estado', ['PENDIENTE', 'APROBADO', 'RECHAZADO', 'ANULADO', 'REEMBOLSADO'])->default('PENDIENTE');
            $table->string('referencia', 80)->nullable();
            $table->foreignId('registrado_por')->nullable()->constrained('usuarios');   // NULL = portal
            $table->dateTime('pagado_at')->nullable();
            $table->timestamps();

            $table->foreign('metodo')->references('codigo')->on('metodos_pago');
            $table->index('orden_id');
            $table->index('pagado_at');
        });
        Sql::check('pagos', 'chk_pago_monto', 'monto > 0');
        Sql::check('pagos', 'chk_pago_fecha', "estado <> 'APROBADO' OR pagado_at IS NOT NULL");

        // Bitácora del simulador. NUNCA se guarda el número completo ni el CVV.
        Schema::create('transacciones_simuladas', function (Blueprint $table) {
            $table->id();
            $table->foreignId('pago_id')->constrained('pagos');
            $table->enum('tipo', ['AUTORIZACION', 'REEMBOLSO'])->default('AUTORIZACION');
            $table->enum('marca', ['VISA', 'MASTERCARD', 'AMEX', 'OTRA']);
            $table->char('ultimos4', 4);
            $table->string('titular', 80);
            $table->enum('resultado', ['APROBADA', 'RECHAZADA']);
            $table->string('codigo_respuesta', 10);                 // 00, 05, 51, 54…
            $table->string('codigo_autorizacion', 12)->nullable();
            $table->string('mensaje', 255);
            $table->timestamp('created_at')->useCurrent();
        });
        Sql::check('transacciones_simuladas', 'chk_ts_ultimos4', [
            'sqlite' => "length(ultimos4) = 4 AND ultimos4 NOT GLOB '*[^0-9]*'",
            'mysql' => "ultimos4 REGEXP '^[0-9]{4}$'",
        ]);
        Sql::check('transacciones_simuladas', 'chk_ts_auth', "resultado <> 'APROBADA' OR codigo_autorizacion IS NOT NULL");
    }

    public function down(): void
    {
        foreach (['transacciones_simuladas', 'pagos', 'orden_detalles', 'ordenes', 'paquete_consumos',
            'paquetes_paciente', 'paquetes'] as $t) {
            Schema::dropIfExists($t);
        }
    }
};
