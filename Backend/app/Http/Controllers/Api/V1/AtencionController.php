<?php

namespace App\Http\Controllers\Api\V1;

use App\Exceptions\ApiException;
use App\Http\Controllers\Controller;
use App\Models\Rol;
use App\Services\CitaService;
use App\Support\Parametros;
use App\Support\Presentador;
use App\Support\Tiempo;
use Carbon\CarbonImmutable;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

/** M07 · Atención clínica: iniciar/finalizar, nota de evolución, planes (RF-19, RF-22 a RF-25, RN-09, RN-13). */
class AtencionController extends Controller
{
    public function __construct(private CitaService $citas) {}

    public function iniciar(Request $request, int $id): JsonResponse
    {
        $cita = $this->citaDelFisio($request, $id);
        DB::transaction(function () use ($cita, $request) {
            $this->citas->transicionar($cita->id, 'EN_CURSO', $request->user()->id, 'Atención iniciada');
            $ahora = Tiempo::db(Tiempo::ahora());
            $existe = DB::table('cita_asistencias')->where('cita_id', $cita->id)->exists();
            $existe
                ? DB::table('cita_asistencias')->where('cita_id', $cita->id)->update(['inicio_real' => $ahora])
                : DB::table('cita_asistencias')->insert(['cita_id' => $cita->id, 'check_in_at' => $ahora, 'inicio_real' => $ahora, 'registrado_por' => $request->user()->id]);
        });

        return response()->json(Presentador::cita($id));
    }

    public function finalizar(Request $request, int $id): JsonResponse
    {
        $cita = $this->citaDelFisio($request, $id);
        $d = $this->validarNota($request);

        DB::transaction(function () use ($cita, $d, $request) {
            $this->citas->transicionar($cita->id, 'COMPLETADA', $request->user()->id, 'Atención finalizada');
            DB::table('cita_asistencias')->where('cita_id', $cita->id)->update(['fin_real' => Tiempo::db(Tiempo::ahora())]);
            $this->guardarNota($cita->id, $d);
        });

        $out = Presentador::cita($id) + ['nota' => $this->nota($id)];
        if ($cita->plan_id) {
            $out['plan'] = $this->progreso((int) $cita->plan_id);
            $out['plan']['alcanzoPrescritas'] = $out['plan']['sesionesRestantes'] <= 0;   // RN-09: proponer cerrar o extender
        }

        return response()->json($out);
    }

    public function verNota(Request $request, int $id): JsonResponse
    {
        $this->citaDelFisio($request, $id, lectura: true);

        return response()->json($this->nota($id) ?? abort(404));
    }

    /** RN-13: solo el fisio que atendió y hasta N horas después; luego, adendum. */
    public function editarNota(Request $request, int $id): JsonResponse
    {
        $this->citaDelFisio($request, $id);
        $nota = DB::table('notas_evolucion')->where('cita_id', $id)->first() ?? abort(404);
        $limite = CarbonImmutable::parse($nota->created_at, 'UTC')->addHours(Parametros::int('nota_edicion_horas', 48));
        if ($nota->bloqueada_at || Tiempo::ahora() > $limite) {
            throw ApiException::conflicto('NOTA_BLOQUEADA', 'La nota ya no se puede editar; agregue un adendum.');
        }
        $this->guardarNota($id, $this->validarNota($request));

        return response()->json($this->nota($id));
    }

    public function adendum(Request $request, int $id): JsonResponse
    {
        $this->citaDelFisio($request, $id);
        $nota = DB::table('notas_evolucion')->where('cita_id', $id)->first() ?? abort(404);
        $d = $request->validate(['texto' => ['required', 'string', 'max:2000']]);
        DB::table('notas_adendum')->insert(['nota_id' => $nota->id, 'texto' => $d['texto'], 'autor_id' => $request->user()->id]);

        return response()->json($this->nota($id), 201);
    }

    // ---------- Planes de tratamiento ----------
    public function crearPlan(Request $request, int $pacienteId): JsonResponse
    {
        $fisio = $request->user()->fisioterapeuta ?? throw ApiException::prohibido('Solo un fisioterapeuta crea planes.');
        DB::table('pacientes')->where('id', $pacienteId)->exists() || abort(404);
        $d = $request->validate([
            'diagnostico' => ['required', 'string', 'max:255'],
            'objetivo' => ['nullable', 'string', 'max:255'],
            'sesionesPrescritas' => ['required', 'integer', 'between:1,100'],
            'fechaInicio' => ['nullable', 'date_format:Y-m-d'],
        ]);
        $id = DB::table('planes_tratamiento')->insertGetId([
            'paciente_id' => $pacienteId, 'fisioterapeuta_id' => $fisio->id, 'diagnostico' => $d['diagnostico'],
            'objetivo' => $d['objetivo'] ?? null, 'sesiones_prescritas' => $d['sesionesPrescritas'],
            'estado' => 'ACTIVO', 'fecha_inicio' => $d['fechaInicio'] ?? Tiempo::hoyLocal(),
            'created_at' => now(), 'updated_at' => now(),
        ]);

        return response()->json($this->progreso($id), 201);
    }

    public function verPlan(Request $request, int $id): JsonResponse
    {
        $plan = DB::table('planes_tratamiento')->find($id) ?? abort(404);
        $this->puedeVerPlan($request, $plan);

        return response()->json($this->progreso($id) + [
            'evolucion' => DB::table('notas_evolucion as n')->join('citas as c', 'c.id', '=', 'n.cita_id')
                ->where('c.plan_id', $id)->where('c.estado', 'COMPLETADA')->orderBy('c.inicio')
                ->get(['c.id as citaId', 'c.inicio', 'n.eva_inicial', 'n.eva_final'])
                ->map(fn ($r) => ['citaId' => $r->citaId, 'fecha' => Tiempo::iso($r->inicio), 'evaInicial' => $r->eva_inicial, 'evaFinal' => $r->eva_final]),
        ]);
    }

    public function cerrarPlan(Request $request, int $id): JsonResponse
    {
        $plan = DB::table('planes_tratamiento')->find($id) ?? abort(404);
        if ($request->user()->fisioterapeuta?->id !== (int) $plan->fisioterapeuta_id) {
            throw ApiException::prohibido();
        }
        if ($plan->estado !== 'ACTIVO') {
            throw ApiException::conflicto('PLAN_CERRADO', 'El plan ya está cerrado.');
        }
        $d = $request->validate(['estado' => ['required', 'in:COMPLETADO,ABANDONADO,DERIVADO'], 'motivo' => ['nullable', 'string', 'max:255']]);
        DB::table('planes_tratamiento')->where('id', $id)->update([
            'estado' => $d['estado'], 'motivo_cierre' => $d['motivo'] ?? null, 'fecha_cierre' => Tiempo::hoyLocal(), 'updated_at' => now(),
        ]);

        return response()->json($this->progreso($id));
    }

    // ---------- helpers ----------
    private function citaDelFisio(Request $request, int $id, bool $lectura = false): object
    {
        $cita = DB::table('citas')->find($id) ?? abort(404);
        $u = $request->user();
        $esSuFisio = $u->fisioterapeuta?->id === (int) $cita->fisioterapeuta_id;
        if (! $esSuFisio && ! ($lectura && $u->tieneRol(Rol::ADMIN))) {
            throw ApiException::prohibido('Solo el fisioterapeuta asignado puede atender esta cita.');
        }

        return $cita;
    }

    private function puedeVerPlan(Request $request, object $plan): void
    {
        $u = $request->user();
        $ok = $u->esPersonalClinica()
            || $u->fisioterapeuta?->id === (int) $plan->fisioterapeuta_id
            || DB::table('citas')->where(['paciente_id' => $plan->paciente_id, 'fisioterapeuta_id' => $u->fisioterapeuta?->id ?? 0])->exists();
        if (! $ok) {
            throw ApiException::prohibido();
        }
    }

    private function validarNota(Request $request): array
    {
        return $request->validate([
            'evaInicial' => ['nullable', 'integer', 'between:0,10'],
            'evaFinal' => ['nullable', 'integer', 'between:0,10'],
            'observaciones' => ['nullable', 'string', 'max:5000'],
            'indicaciones' => ['nullable', 'string', 'max:2000'],
            'tecnicas' => ['array'],
            'tecnicas.*' => ['integer', 'exists:tecnicas,id'],
        ]);
    }

    private function guardarNota(int $citaId, array $d): void
    {
        $datos = [
            'eva_inicial' => $d['evaInicial'] ?? null, 'eva_final' => $d['evaFinal'] ?? null,
            'observaciones' => $d['observaciones'] ?? null, 'indicaciones' => $d['indicaciones'] ?? null, 'updated_at' => now(),
        ];
        $nota = DB::table('notas_evolucion')->where('cita_id', $citaId)->first();
        if ($nota) {
            DB::table('notas_evolucion')->where('id', $nota->id)->update($datos);
            $notaId = $nota->id;
        } else {
            $notaId = DB::table('notas_evolucion')->insertGetId($datos + ['cita_id' => $citaId, 'created_at' => now()]);
        }
        if (array_key_exists('tecnicas', $d)) {
            DB::table('nota_tecnica')->where('nota_id', $notaId)->delete();
            foreach (array_unique($d['tecnicas']) as $t) {
                DB::table('nota_tecnica')->insert(['nota_id' => $notaId, 'tecnica_id' => $t]);
            }
        }
    }

    private function nota(int $citaId): ?array
    {
        $n = DB::table('notas_evolucion')->where('cita_id', $citaId)->first();
        if (! $n) {
            return null;
        }

        return [
            'id' => $n->id, 'citaId' => $citaId, 'evaInicial' => $n->eva_inicial, 'evaFinal' => $n->eva_final,
            'observaciones' => $n->observaciones, 'indicaciones' => $n->indicaciones,
            'tecnicas' => DB::table('nota_tecnica as nt')->join('tecnicas as t', 't.id', '=', 'nt.tecnica_id')
                ->where('nt.nota_id', $n->id)->orderBy('t.nombre')->pluck('t.nombre'),
            'adendums' => DB::table('notas_adendum')->where('nota_id', $n->id)->orderBy('id')->get(['texto', 'autor_id as autorId', 'created_at as fecha']),
            'creadaEn' => Tiempo::iso($n->created_at),
        ];
    }

    private function progreso(int $planId): array
    {
        $p = DB::table('planes_tratamiento')->find($planId);
        $v = DB::table('v_plan_progreso')->where('plan_id', $planId)->first();

        return [
            'id' => $p->id, 'pacienteId' => $p->paciente_id, 'fisioterapeutaId' => $p->fisioterapeuta_id,
            'diagnostico' => $p->diagnostico, 'objetivo' => $p->objetivo, 'estado' => $p->estado,
            'fechaInicio' => $p->fecha_inicio, 'fechaCierre' => $p->fecha_cierre,
            'sesionesPrescritas' => (int) $p->sesiones_prescritas,
            'sesionesRealizadas' => (int) $v->sesiones_realizadas,
            'sesionesRestantes' => (int) $v->sesiones_restantes,
            'ultimaSesion' => Tiempo::iso($v->ultima_sesion),
        ];
    }
}
