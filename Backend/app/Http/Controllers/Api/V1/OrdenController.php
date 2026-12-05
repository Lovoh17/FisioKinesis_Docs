<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Controllers\Controller;
use App\Services\AuditoriaService;
use App\Services\NotificacionService;
use App\Services\OrdenService;
use App\Support\Database\Sql;
use App\Support\Presentador;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;

/** M08 · Caja: órdenes, saldo y cobros (RF-26, RF-27). */
class OrdenController extends Controller
{
    public function __construct(
        private OrdenService $ordenes,
        private NotificacionService $avisos,
        private AuditoriaService $auditoria,
    ) {}

    public function index(Request $request): JsonResponse
    {
        $buscar = trim((string) $request->query('q', ''));
        $ids = DB::table('v_orden_saldo as s')
            ->when($request->query('pacienteId'), fn ($q, $v) => $q->where('s.paciente_id', $v))
            ->when($request->query('estado'), fn ($q, $v) => $q->where('s.estado', $v))
            ->when($request->boolean('conSaldo'), fn ($q) => $q->whereRaw('s.saldo > 0.004'))
            // buscador por paciente (nombre sin tildes, expediente) o número de orden (QA F-01)
            ->when($buscar !== '', function ($q) use ($buscar) {
                $like = '%'.str_replace(['%', '_'], ['\%', '\_'], Str::lower(Str::ascii($buscar))).'%';
                $nombre = Sql::isSqlite() ? "sin_acentos(pe.nombres || ' ' || pe.apellidos)" : "CONCAT(pe.nombres, ' ', pe.apellidos)";
                $q->leftJoin('pacientes as pa', 'pa.id', '=', 's.paciente_id')
                    ->leftJoin('personas as pe', 'pe.id', '=', 'pa.persona_id')
                    ->where(fn ($w) => $w->whereRaw("{$nombre} like ?", [$like])
                        ->orWhereRaw('lower(pa.codigo_expediente) like ?', [$like])
                        ->orWhereRaw('lower(s.numero) like ?', [$like]));
            })
            ->orderByDesc('s.orden_id')->limit(100)->pluck('s.orden_id');

        return response()->json(['data' => $ids->map(fn ($id) => Presentador::orden($id))]);
    }

    public function show(int $id): JsonResponse
    {
        DB::table('ordenes')->where('id', $id)->exists() || abort(404);

        return response()->json(Presentador::orden($id));
    }

    public function pagar(Request $request, int $id): JsonResponse
    {
        DB::table('ordenes')->where('id', $id)->exists() || abort(404);
        $d = $request->validate([
            'metodo' => ['required', 'exists:metodos_pago,codigo'],
            'monto' => ['required', 'numeric', 'gt:0'],
            'referencia' => ['nullable', 'string', 'max:80'],
        ]);
        DB::transaction(function () use ($id, $d, $request) {
            $pagoId = $this->ordenes->registrarPago($id, $d['metodo'], (float) $d['monto'], $d['referencia'] ?? null, $request->user()->id);
            if ($citaId = DB::table('orden_detalles')->where('orden_id', $id)->whereNotNull('cita_id')->value('cita_id')) {
                $this->avisos->pagoAprobado($citaId, $pagoId, false);   // recibo por correo al paciente
            }
            $this->auditoria->registrar('CREATE', 'pagos', $pagoId, null, ['orden_id' => $id, 'metodo' => $d['metodo'], 'monto' => $d['monto']], $request->user()->id);
        });

        return response()->json(Presentador::orden($id), 201);
    }
}
