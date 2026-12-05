<?php

namespace App\Http\Controllers\Api\V1;

use App\Exceptions\ApiException;
use App\Http\Controllers\Controller;
use App\Models\Rol;
use App\Models\Usuario;
use App\Services\PersonaService;
use App\Support\Database\Sql;
use App\Support\Presentador;
use App\Support\Tiempo;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;

/** M06 · Pacientes y expediente (RF-04 a RF-07, RF-55, RNF-08). */
class PacienteController extends Controller
{
    public function __construct(private PersonaService $personas) {}

    /** Búsqueda por nombre, teléfono, documento o código de expediente. */
    public function index(Request $request): JsonResponse
    {
        $q = trim((string) $request->query('q', ''));
        $u = $request->user();

        $ids = DB::table('pacientes as pa')->join('personas as pe', 'pe.id', '=', 'pa.persona_id')
            ->leftJoin('persona_contactos as pc', 'pc.persona_id', '=', 'pe.id')
            ->where('pa.activo', true)
            ->when($q !== '', function ($w) use ($q) {
                $like = '%'.str_replace(['%', '_'], ['\%', '\_'], Str::lower(Str::ascii($q))).'%';
                // nombre completo sin tildes ni mayúsculas (sin_acentos() se registra en AppServiceProvider)
                $nombre = Sql::isSqlite()
                    ? "sin_acentos(pe.nombres || ' ' || pe.apellidos)"
                    : "CONCAT(pe.nombres, ' ', pe.apellidos)";
                $w->where(fn ($x) => $x->whereRaw("{$nombre} like ?", [$like])
                    ->orWhere('pc.valor', 'like', $like)->orWhere('pe.numero_documento', 'like', $like)
                    ->orWhereRaw('lower(pa.codigo_expediente) like ?', [$like]));
            })
            // un fisio solo ve a sus pacientes (RF-55)
            ->when(! $u->esPersonalClinica(), fn ($w) => $w->whereIn('pa.id', $this->pacientesDelFisio($u)))
            ->distinct()
            // orden alfabético sin tildes: Méndez antes que Morales (QA F-03)
            ->orderByRaw(Sql::isSqlite() ? 'sin_acentos(pe.apellidos), sin_acentos(pe.nombres)' : 'pe.apellidos, pe.nombres')
            ->limit(50)->pluck('pa.id');

        return response()->json(['data' => $ids->map(fn ($id) => Presentador::paciente($id))]);
    }

    public function store(Request $request): JsonResponse
    {
        $d = $request->validate([
            'nombres' => ['required', 'string', 'max:80'],
            'apellidos' => ['required', 'string', 'max:80'],
            'telefono' => ['required', 'string', 'max:20'],
            'email' => ['nullable', 'email', 'max:120'],
            'tipoDocumento' => ['nullable', 'exists:tipos_documento,codigo', 'required_with:numeroDocumento'],
            'numeroDocumento' => ['nullable', 'string', 'max:30', 'required_with:tipoDocumento'],
            'fechaNacimiento' => ['nullable', 'date', 'before:today'],
            'sexo' => ['nullable', 'in:F,M,X'],
            'medicoReferente' => ['nullable', 'string', 'max:120'],
            'diagnosticoReferencia' => ['nullable', 'string', 'max:255'],
            'contactoEmergencia' => ['nullable', 'array'],
            'contactoEmergencia.nombre' => ['required_with:contactoEmergencia', 'string', 'max:120'],
            'contactoEmergencia.parentesco' => ['required_with:contactoEmergencia', 'string', 'max:40'],
            'contactoEmergencia.telefono' => ['required_with:contactoEmergencia', 'string', 'max:20'],
            'direccion' => ['nullable', 'array'],
            'direccion.linea1' => ['required_with:direccion', 'string', 'max:200'],
            'direccion.referencia' => ['nullable', 'string', 'max:200'],
            'direccion.zona' => ['nullable', 'integer', 'between:1,25'],
            'direccion.municipioId' => ['required_with:direccion', 'exists:municipios,id'],
        ]);

        if (! empty($d['numeroDocumento']) && DB::table('personas')->where(['tipo_documento' => $d['tipoDocumento'], 'numero_documento' => $d['numeroDocumento']])->exists()) {
            throw ApiException::conflicto('PACIENTE_DUPLICADO', 'Ya existe una persona con ese documento.');
        }

        $id = DB::transaction(function () use ($d) {
            $persona = $this->personas->crearPersona([
                'nombres' => $d['nombres'], 'apellidos' => $d['apellidos'], 'telefono' => $d['telefono'],
                'email_contacto' => $d['email'] ?? null, 'tipo_documento' => $d['tipoDocumento'] ?? null,
                'numero_documento' => $d['numeroDocumento'] ?? null, 'fecha_nacimiento' => $d['fechaNacimiento'] ?? null,
                'sexo' => $d['sexo'] ?? null,
            ]);
            $paciente = $this->personas->crearPaciente($persona, 'RECEPCION', [
                'medico_referente' => $d['medicoReferente'] ?? null,
                'diagnostico_referencia' => $d['diagnosticoReferencia'] ?? null,
            ]);
            if (! empty($d['contactoEmergencia'])) {
                DB::table('contactos_emergencia')->insert(['paciente_id' => $paciente->id] + $d['contactoEmergencia']);
            }
            if (! empty($d['direccion'])) {
                DB::table('direcciones')->insert([
                    'persona_id' => $persona->id, 'linea1' => $d['direccion']['linea1'],
                    'referencia' => $d['direccion']['referencia'] ?? null, 'zona' => $d['direccion']['zona'] ?? null,
                    'municipio_id' => $d['direccion']['municipioId'], 'es_principal' => true,
                ]);
            }

            return $paciente->id;
        });
        app(\App\Services\AuditoriaService::class)->registrar('CREATE', 'pacientes', $id, null,
            ['nombres' => $d['nombres'], 'apellidos' => $d['apellidos'], 'telefono' => $d['telefono']]);

        return response()->json(Presentador::paciente($id), 201);
    }

    /** Recepción ve datos administrativos; admin y el fisio tratante ven también lo clínico (auditado). */
    public function show(Request $request, int $id): JsonResponse
    {
        DB::table('pacientes')->where('id', $id)->exists() || abort(404);
        $u = $request->user();
        $clinico = $this->puedeVerClinico($u, $id);
        if (! $u->esPersonalClinica() && ! $clinico) {
            throw ApiException::prohibido();
        }
        if ($clinico) {
            $this->auditarLectura($u->id, $id, $request);
        }

        $out = Presentador::paciente($id, $clinico);
        $out['direcciones'] = DB::table('direcciones')->where('persona_id', $out['personaId'])->where('activo', true)
            ->get(['id', 'alias', 'linea1', 'referencia', 'zona', 'municipio_id as municipioId', 'es_principal as esPrincipal']);
        $out['citas'] = DB::table('v_agenda')->where('paciente_id', $id)->orderByDesc('inicio')->limit(20)->get()
            ->map(fn ($c) => ['id' => $c->id, 'inicio' => Tiempo::iso($c->inicio), 'estado' => $c->estado, 'servicio' => $c->servicio, 'fisioterapeuta' => $c->fisioterapeuta]);

        return response()->json($out);
    }

    public function storeCondicion(Request $request, int $id): JsonResponse
    {
        $u = $request->user();
        if (! $this->puedeVerClinico($u, $id)) {
            throw ApiException::prohibido();
        }
        $d = $request->validate([
            'tipo' => ['required', 'in:ALERGIA,CIRUGIA,ENFERMEDAD_CRONICA,MEDICAMENTO,LESION_PREVIA,OTRO'],
            'descripcion' => ['required', 'string', 'max:255'],
            'fecha' => ['nullable', 'date'],
        ]);
        DB::table('paciente_condiciones')->insert([
            'paciente_id' => $id, 'tipo' => $d['tipo'], 'descripcion' => $d['descripcion'],
            'fecha' => $d['fecha'] ?? null, 'registrado_por' => $u->id,
        ]);
        app(\App\Services\AuditoriaService::class)->registrar('UPDATE', 'pacientes', $id, null, ['condicion' => $d['tipo'], 'descripcion' => $d['descripcion']]);

        return response()->json(Presentador::paciente($id, true), 201);
    }

    private function puedeVerClinico(Usuario $u, int $pacienteId): bool
    {
        if ($u->tieneRol(Rol::ADMIN)) {
            return true;
        }

        return $u->fisioterapeuta && $this->pacientesDelFisio($u)->contains($pacienteId);
    }

    /** Pacientes con cita o plan con este fisio. */
    private function pacientesDelFisio(Usuario $u)
    {
        $fid = $u->fisioterapeuta?->id ?? 0;

        return DB::table('citas')->where('fisioterapeuta_id', $fid)->pluck('paciente_id')
            ->merge(DB::table('planes_tratamiento')->where('fisioterapeuta_id', $fid)->pluck('paciente_id'))
            ->map(fn ($v) => (int) $v)->unique()->values();
    }

    private function auditarLectura(int $usuarioId, int $pacienteId, Request $request): void
    {
        DB::table('auditoria')->insert([
            'usuario_id' => $usuarioId, 'accion' => 'READ', 'entidad' => 'pacientes', 'entidad_id' => $pacienteId, 'ip' => $request->ip(),
        ]);
    }
}
