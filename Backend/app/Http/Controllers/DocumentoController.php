<?php

namespace App\Http\Controllers;

use App\Services\ReporteService;
use App\Support\Presentador;
use App\Support\Tiempo;
use Barryvdh\DomPDF\Facade\Pdf;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Symfony\Component\HttpFoundation\Response;

/**
 * Descargas con enlace firmado temporal (middleware "signed"): la app pide el enlace con su
 * token Bearer y luego lo abre en el navegador, que descarga el archivo sin cabeceras.
 */
class DocumentoController extends Controller
{
    public function __construct(private ReporteService $reportes) {}

    /** RF-28 · Comprobante interno de pago (no es factura fiscal). */
    public function comprobante(int $orden): Response
    {
        DB::table('ordenes')->where('id', $orden)->exists() || abort(404);
        $o = Presentador::orden($orden);
        $p = Presentador::paciente($o['pacienteId']);
        $cita = DB::table('orden_detalles')->where('orden_id', $orden)->whereNotNull('cita_id')->value('cita_id');

        $pdf = Pdf::loadView('documentos.comprobante', [
            'orden' => $o,
            'paciente' => $p,
            'cita' => $cita ? \App\Support\CitaInfo::de($cita) : null,
            'emitido' => Tiempo::local(Tiempo::ahora())->format('d/m/Y H:i'),
            'simulado' => DB::table('pagos')->where('orden_id', $orden)->where('metodo', 'TARJETA_ONLINE')->exists(),
        ])->setPaper('letter');

        return $pdf->stream("comprobante-{$o['numero']}.pdf");
    }

    /** RF-35 · Exportar un reporte a Excel (CSV) o PDF. */
    public function reporte(Request $request, string $tipo): Response
    {
        $r = $this->reportes->generar($tipo, $request->query('desde'), $request->query('hasta'));
        $nombre = "reporte-{$tipo}-{$r['desde']}-al-{$r['hasta']}";

        if ($request->query('formato') === 'pdf') {
            // inline: el navegador lo muestra directo en la pestaña nueva (QA AD-01)
            return Pdf::loadView('documentos.reporte', ['r' => ReporteService::formateado($r), 'emitido' => Tiempo::local(Tiempo::ahora())->format('d/m/Y H:i')])
                ->setPaper('letter', 'landscape')->stream("{$nombre}.pdf");
        }

        return response($this->reportes->aCsv($r), 200, [
            'Content-Type' => 'text/csv; charset=UTF-8',
            'Content-Disposition' => "attachment; filename=\"{$nombre}.csv\"",
        ]);
    }
}
