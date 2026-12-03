<?php

use App\Support\Database\Sql;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

/**
 * Vistas de datos derivados: se calculan, no se guardan (ver análisis de normalización).
 * Las funciones de fecha y concatenación cambian entre SQLite y MySQL.
 */
return new class extends Migration
{
    private const VISTAS = [
        'v_agenda', 'v_paciente_inasistencias', 'v_orden_saldo', 'v_paquete_saldo',
        'v_plan_progreso', 'v_tarifa_eleccion_vigente', 'v_precio_vigente',
    ];

    public function up(): void
    {
        $sqlite = Sql::isSqlite();
        $hoy = $sqlite ? "date('now')" : 'CURRENT_DATE';
        $hace90 = $sqlite ? "datetime('now', '-90 days')" : 'UTC_TIMESTAMP() - INTERVAL 90 DAY';
        $int = $sqlite ? 'INTEGER' : 'SIGNED';
        $concat = fn (string $a, string $b) => $sqlite ? "{$a} || ' ' || {$b}" : "CONCAT({$a}, ' ', {$b})";

        DB::statement("CREATE VIEW v_precio_vigente AS
            SELECT servicio_id, modalidad, precio
            FROM servicio_precios
            WHERE vigente_desde <= {$hoy} AND (vigente_hasta IS NULL OR vigente_hasta >= {$hoy})");

        DB::statement("CREATE VIEW v_tarifa_eleccion_vigente AS
            SELECT fisioterapeuta_id, monto
            FROM tarifas_eleccion_fisio
            WHERE vigente_desde <= {$hoy} AND (vigente_hasta IS NULL OR vigente_hasta >= {$hoy})");

        DB::statement("CREATE VIEW v_plan_progreso AS
            SELECT p.id AS plan_id, p.paciente_id, p.sesiones_prescritas,
                   COUNT(c.id) AS sesiones_realizadas,
                   CAST(p.sesiones_prescritas AS {$int}) - COUNT(c.id) AS sesiones_restantes,
                   MAX(c.inicio) AS ultima_sesion
            FROM planes_tratamiento p
            LEFT JOIN citas c ON c.plan_id = p.id AND c.estado = 'COMPLETADA'
            GROUP BY p.id, p.paciente_id, p.sesiones_prescritas");

        DB::statement("CREATE VIEW v_paquete_saldo AS
            SELECT pp.id AS paquete_paciente_id, pp.paciente_id, pp.sesiones_compradas,
                   COUNT(pc.id) AS sesiones_usadas,
                   CAST(pp.sesiones_compradas AS {$int}) - COUNT(pc.id) AS sesiones_disponibles,
                   pp.vence_en, pp.estado
            FROM paquetes_paciente pp
            LEFT JOIN paquete_consumos pc ON pc.paquete_paciente_id = pp.id
            GROUP BY pp.id, pp.paciente_id, pp.sesiones_compradas, pp.vence_en, pp.estado");

        // ROUND: en SQLite los DECIMAL se guardan como REAL; se redondea a centavos
        DB::statement("CREATE VIEW v_orden_saldo AS
            SELECT o.id AS orden_id, o.numero, o.paciente_id, o.estado,
                   ROUND(COALESCE(d.total, 0), 2) AS total,
                   ROUND(COALESCE(pg.pagado, 0), 2) AS pagado,
                   ROUND(COALESCE(d.total, 0) - COALESCE(pg.pagado, 0), 2) AS saldo
            FROM ordenes o
            LEFT JOIN (SELECT orden_id, SUM(cantidad * precio_unitario) AS total
                       FROM orden_detalles GROUP BY orden_id) d ON d.orden_id = o.id
            LEFT JOIN (SELECT orden_id, SUM(monto) AS pagado
                       FROM pagos WHERE estado = 'APROBADO' GROUP BY orden_id) pg ON pg.orden_id = o.id");

        DB::statement("CREATE VIEW v_paciente_inasistencias AS
            SELECT paciente_id, COUNT(*) AS no_shows_90d
            FROM citas
            WHERE estado = 'NO_ASISTIO' AND inicio >= {$hace90}
            GROUP BY paciente_id");

        $fisio = $concat('pf.nombres', 'pf.apellidos');
        $pac = $concat('pp.nombres', 'pp.apellidos');
        DB::statement("CREATE VIEW v_agenda AS
            SELECT c.id, c.codigo_reserva, c.inicio, c.fin, c.bloqueo_inicio, c.bloqueo_fin,
                   c.estado, e.color, c.modalidad, c.consultorio_id, c.fisio_elegido, c.canal_reserva,
                   c.fisioterapeuta_id, {$fisio} AS fisioterapeuta,
                   c.paciente_id, {$pac} AS paciente,
                   s.nombre AS servicio
            FROM citas c
            JOIN estados_cita e    ON e.codigo = c.estado
            JOIN fisioterapeutas f ON f.id = c.fisioterapeuta_id
            JOIN personas pf       ON pf.id = f.persona_id
            JOIN pacientes pa      ON pa.id = c.paciente_id
            JOIN personas pp       ON pp.id = pa.persona_id
            JOIN servicios s       ON s.id = c.servicio_id");
    }

    public function down(): void
    {
        foreach (self::VISTAS as $v) {
            DB::statement("DROP VIEW IF EXISTS {$v}");
        }
    }
};
