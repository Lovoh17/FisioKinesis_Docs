<?php

namespace App\Http\Controllers\Api\V1;

use App\Exceptions\ApiException;
use App\Http\Controllers\Controller;
use App\Models\Rol;
use App\Services\ReporteService;
use App\Support\Tiempo;
use Carbon\CarbonImmutable;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\URL;

/** M11 · Reportes (RF-32 a RF-35), enlaces de descarga y bitácora de auditoría (RF-36). */
class ReporteController extends Controller
{
    public function __construct(private ReporteService $reportes) {}

    public function ver(Request $request, string $tipo): JsonResponse
    {
        [$desde, $hasta] = $this->rango($request, $tipo);

        return response()->json($this->reportes->generar($tipo, $desde, $hasta));
    }

    /** Enlace firmado (10 min) para descargar el reporte en Excel (CSV) o PDF. */
    public function enlace(Request $request, string $tipo): JsonResponse
    {
        [$desde, $hasta] = $this->rango($request, $tipo);
        $formato = $request->query('formato') === 'pdf' ? 'pdf' : 'csv';

        return response()->json(['url' => URL::temporarySignedRoute('reporte.exportar', now()->addMinutes(10),
            ['tipo' => $tipo, 'desde' => $desde, 'hasta' => $hasta, 'formato' => $formato])]);
    }

    /** Enlace firmado (30 min) al comprobante PDF de una orden. Paciente: solo sus órdenes. */
    public function comprobante(Request $request, int $orden): JsonResponse
    {
        $o = DB::table('ordenes')->find($orden) ?? abort(404);
        $u = $request->user();
        if (! $u->esPersonalClinica() && DB::table('pacientes')->where('persona_id', $u->persona_id)->value('id') !== (int) $o->paciente_id) {
            throw ApiException::prohibido();
        }

        return response()->json(['url' => URL::temporarySignedRoute('comprobante.pdf', now()->addMinutes(30), ['orden' => $orden])]);
    }

    /** RF-36 · Bitácora: quién hizo qué y cuándo. */
    public function auditoria(Request $request): JsonResponse
    {
        $d = $request->validate([
            'entidad' => ['nullable', 'string', 'max:50'],
            'accion' => ['nullable', 'in:CREATE,UPDATE,DELETE,READ,LOGIN,LOGIN_FAIL,LOGOUT'],
            'usuarioId' => ['nullable', 'integer'],
            'desde' => ['nullable', 'date_format:Y-m-d'],
            'hasta' => ['nullable', 'date_format:Y-m-d'],
            'pagina' => ['nullable', 'integer', 'min:1'],
        ]);
        $q = DB::table('auditoria as a')
            ->leftJoin('usuarios as u', 'u.id', '=', 'a.usuario_id')->leftJoin('personas as p', 'p.id', '=', 'u.persona_id')
            ->when($d['entidad'] ?? null, fn ($q, $v) => $q->where('a.entidad', $v))
            ->when($d['accion'] ?? null, fn ($q, $v) => $q->where('a.accion', $v))
            ->when($d['usuarioId'] ?? null, fn ($q, $v) => $q->where('a.usuario_id', $v))
            ->when($d['desde'] ?? null, fn ($q, $v) => $q->where('a.created_at', '>=', Tiempo::db(Tiempo::rangoDia($v)[0])))
            ->when($d['hasta'] ?? null, fn ($q, $v) => $q->where('a.created_at', '<', Tiempo::db(Tiempo::rangoDia($v)[1])));

        $total = (clone $q)->count();
        $porPagina = 50;
        $pagina = (int) ($d['pagina'] ?? 1);
        $filas = $q->orderByDesc('a.id')->offset(($pagina - 1) * $porPagina)->limit($porPagina)
            ->get(['a.*', 'u.email', 'p.nombres', 'p.apellidos']);

        return response()->json([
            'data' => $filas->map(fn ($a) => [
                'id' => $a->id,
                'fecha' => Tiempo::iso($a->created_at),
                'usuario' => $a->usuario_id ? trim("{$a->nombres} {$a->apellidos}") : 'Sistema',
                'email' => $a->email,
                'accion' => $a->accion,
                'entidad' => $a->entidad,
                'entidadId' => $a->entidad_id,
                'antes' => $a->datos_antes ? json_decode($a->datos_antes, true) : null,
                'despues' => $a->datos_despues ? json_decode($a->datos_despues, true) : null,
                'ip' => $a->ip,
            ]),
            'meta' => ['pagina' => $pagina, 'porPagina' => $porPagina, 'total' => $total],
            'entidades' => DB::table('auditoria')->distinct()->orderBy('entidad')->pluck('entidad'),
        ]);
    }

    /** @return array{0:string,1:string} */
    private function rango(Request $request, string $tipo): array
    {
        if ($tipo === 'ingresos' && ! $request->user()->tieneRol(Rol::ADMIN)) {
            throw ApiException::prohibido('Solo administración ve los ingresos.');
        }
        $d = $request->validate([
            'desde' => ['nullable', 'date_format:Y-m-d'],
            'hasta' => ['nullable', 'date_format:Y-m-d'],
        ]);
        $hoy = CarbonImmutable::parse(Tiempo::hoyLocal());

        return [$d['desde'] ?? $hoy->startOfMonth()->toDateString(), $d['hasta'] ?? $hoy->toDateString()];
    }
}
