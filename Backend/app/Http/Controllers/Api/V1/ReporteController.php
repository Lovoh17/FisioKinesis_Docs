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

        return response()->json(\App\Services\ReporteService::formateado($this->reportes->generar($tipo, $desde, $hasta)));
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
                'entidadNombre' => self::ENTIDADES[$a->entidad] ?? ucfirst(str_replace('_', ' ', $a->entidad)),
                'entidadId' => $a->entidad_id,
                // nombre legible del registro en vez de "pacientes #11" (QA F-04 / AF-07)
                'registro' => $a->entidad_id ? self::describir($a->entidad, (int) $a->entidad_id) : null,
                'antes' => $a->datos_antes ? json_decode($a->datos_antes, true) : null,
                'despues' => $a->datos_despues ? json_decode($a->datos_despues, true) : null,
                'ip' => $a->ip,
            ]),
            'meta' => ['pagina' => $pagina, 'porPagina' => $porPagina, 'total' => $total],
            'entidades' => DB::table('auditoria')->distinct()->orderBy('entidad')->pluck('entidad')
                ->map(fn ($e) => ['valor' => $e, 'nombre' => self::ENTIDADES[$e] ?? ucfirst(str_replace('_', ' ', $e))])->values(),
            // para el filtro por usuario (QA D-02)
            'usuarios' => DB::table('usuarios as u')->join('personas as p', 'p.id', '=', 'u.persona_id')
                ->whereIn('u.id', DB::table('auditoria')->whereNotNull('usuario_id')->distinct()->pluck('usuario_id'))
                ->orderBy('p.nombres')->get(['u.id', 'p.nombres', 'p.apellidos'])
                ->map(fn ($u) => ['id' => $u->id, 'nombre' => trim("{$u->nombres} {$u->apellidos}")])->values(),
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

    private const ENTIDADES = [
        'citas' => 'Cita', 'pacientes' => 'Paciente', 'usuarios' => 'Usuario', 'pagos' => 'Pago',
        'ordenes' => 'Orden', 'tarifas_eleccion_fisio' => 'Recargo de fisio', 'fisioterapeutas' => 'Fisioterapeuta',
        'expedientes' => 'Expediente', 'notas_evolucion' => 'Nota de evolución', 'horarios' => 'Horario',
    ];

    /** Texto legible del registro auditado: nombre del paciente, código de cita, número de orden… */
    private static function describir(string $entidad, int $id): ?string
    {
        $persona = fn ($personaId) => ($p = DB::table('personas')->where('id', $personaId)->first(['nombres', 'apellidos']))
            ? trim("{$p->nombres} {$p->apellidos}") : null;

        try {
            return match ($entidad) {
                'pacientes', 'expedientes' => ($pa = DB::table('pacientes')->where('id', $id)->first(['persona_id', 'codigo_expediente']))
                    ? $persona($pa->persona_id)." ({$pa->codigo_expediente})" : null,
                'usuarios' => ($u = DB::table('usuarios')->where('id', $id)->first(['persona_id', 'email']))
                    ? ($persona($u->persona_id) ?? $u->email)." · {$u->email}" : null,
                'fisioterapeutas', 'tarifas_eleccion_fisio' => ($f = DB::table('fisioterapeutas')->where('id', $id)->value('persona_id'))
                    ? $persona($f) : null,
                'citas' => ($c = DB::table('citas as c')->join('pacientes as pa', 'pa.id', '=', 'c.paciente_id')
                    ->where('c.id', $id)->first(['c.codigo_reserva', 'c.inicio', 'pa.persona_id']))
                    ? "{$c->codigo_reserva} · ".$persona($c->persona_id).' · '.Tiempo::local(Tiempo::utc($c->inicio))->format('d/m/Y H:i') : null,
                'ordenes' => DB::table('ordenes')->where('id', $id)->value('numero'),
                'pagos' => ($p = DB::table('pagos as pg')->join('ordenes as o', 'o.id', '=', 'pg.orden_id')
                    ->where('pg.id', $id)->first(['o.numero', 'pg.monto']))
                    ? 'Q '.number_format((float) $p->monto, 2)." · {$p->numero}" : null,
                default => null,
            };
        } catch (\Throwable) {
            return null;
        }
    }
}
