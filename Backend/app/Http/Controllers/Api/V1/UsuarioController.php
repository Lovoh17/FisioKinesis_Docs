<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Controllers\Controller;
use App\Models\Rol;
use App\Models\Usuario;
use App\Services\PersonaService;
use App\Support\Presentador;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\Rule;

/** M02 · Usuarios y roles (RF-02, RF-55, RF-56). Solo ADMIN. */
class UsuarioController extends Controller
{
    public function __construct(private PersonaService $personas) {}

    public function index(Request $request): JsonResponse
    {
        $q = Usuario::with('persona', 'roles')
            ->when($request->query('rol'), fn ($q, $rol) => $q->whereHas('roles', fn ($r) => $r->where('codigo', $rol)))
            ->orderBy('id')->get();

        return response()->json(['data' => $q->map(fn (Usuario $u) => $u->resumen() + ['activo' => $u->activo])]);
    }

    public function store(Request $request): JsonResponse
    {
        $d = $request->validate([
            'nombres' => ['required', 'string', 'max:80'],
            'apellidos' => ['required', 'string', 'max:80'],
            'email' => ['required', 'email', 'max:120', 'unique:usuarios,email'],
            'password' => ['required', 'string', 'min:8'],
            'telefono' => ['nullable', 'string', 'max:20'],
            'roles' => ['required', 'array', 'min:1'],
            'roles.*' => [Rule::in([Rol::ADMIN, Rol::RECEPCION, Rol::FISIOTERAPEUTA])],
            'fisioterapeuta' => ['required_if:roles.*,FISIOTERAPEUTA', 'array'],
            'fisioterapeuta.numeroColegiado' => ['nullable', 'string', 'max:30', 'unique:fisioterapeutas,numero_colegiado'],
            'fisioterapeuta.atiendeDomicilio' => ['boolean'],
            'fisioterapeuta.aceptaReservaOnline' => ['boolean'],
            'fisioterapeuta.color' => ['nullable', 'regex:/^#[0-9A-Fa-f]{6}$/'],
            'fisioterapeuta.biografia' => ['nullable', 'string', 'max:1000'],
            'fisioterapeuta.especialidades' => ['array'],
            'fisioterapeuta.especialidades.*' => ['integer', 'exists:especialidades,id'],
            'fisioterapeuta.servicios' => ['array'],
            'fisioterapeuta.servicios.*' => ['integer', 'exists:servicios,id'],
            'fisioterapeuta.recargoEleccion' => ['nullable', 'numeric', 'min:0', 'max:'.\App\Support\Parametros::int('recargo_eleccion_max', 500)],
        ]);

        $usuario = DB::transaction(function () use ($d) {
            $persona = $this->personas->crearPersona($d);
            $usuario = $this->personas->crearUsuario($persona, $d['email'], $d['password'], $d['roles']);

            if (in_array(Rol::FISIOTERAPEUTA, $d['roles'], true)) {
                $f = $d['fisioterapeuta'] ?? [];
                $fisioId = DB::table('fisioterapeutas')->insertGetId([
                    'persona_id' => $persona->id,
                    'numero_colegiado' => $f['numeroColegiado'] ?? null,
                    'biografia' => $f['biografia'] ?? null,
                    'atiende_domicilio' => $f['atiendeDomicilio'] ?? false,
                    'acepta_reserva_online' => $f['aceptaReservaOnline'] ?? true,
                    'color_agenda' => $f['color'] ?? '#2E7D32',
                    'activo' => true,
                ]);
                foreach ($f['especialidades'] ?? [] as $e) {
                    DB::table('fisioterapeuta_especialidad')->insert(['fisioterapeuta_id' => $fisioId, 'especialidad_id' => $e]);
                }
                foreach ($f['servicios'] ?? [] as $s) {
                    DB::table('fisioterapeuta_servicio')->insert(['fisioterapeuta_id' => $fisioId, 'servicio_id' => $s]);
                }
                DB::table('tarifas_eleccion_fisio')->insert([
                    'fisioterapeuta_id' => $fisioId, 'monto' => $f['recargoEleccion'] ?? 0, 'vigente_desde' => \App\Support\Tiempo::hoyLocal(),
                ]);
            }

            return $usuario;
        });

        $out = $usuario->fresh()->resumen();
        app(\App\Services\AuditoriaService::class)->registrar('CREATE', 'usuarios', $usuario->id, null, ['email' => $d['email'], 'roles' => $d['roles']]);
        if ($out['fisioterapeutaId']) {
            $out['fisioterapeuta'] = Presentador::fisio($out['fisioterapeutaId']);
        }

        return response()->json($out, 201);
    }

    public function update(Request $request, Usuario $usuario): JsonResponse
    {
        $d = $request->validate([
            'activo' => ['boolean'],
            'password' => ['nullable', 'string', 'min:8'],
            'roles' => ['array', 'min:1'],
            'roles.*' => [Rule::in([Rol::ADMIN, Rol::RECEPCION, Rol::FISIOTERAPEUTA, Rol::PACIENTE])],
        ]);

        DB::transaction(function () use ($usuario, $d) {
            if (array_key_exists('activo', $d)) {
                $usuario->activo = $d['activo'];
                if (! $d['activo']) {
                    $usuario->tokens()->delete();   // cierra sus sesiones
                }
            }
            if (! empty($d['password'])) {
                $usuario->password_hash = $d['password'];
            }
            $usuario->save();

            if (isset($d['roles'])) {
                DB::table('usuario_rol')->where('usuario_id', $usuario->id)->delete();
                foreach (array_unique($d['roles']) as $rol) {
                    DB::table('usuario_rol')->insert(['usuario_id' => $usuario->id, 'rol' => $rol]);
                }
            }
        });

        app(\App\Services\AuditoriaService::class)->registrar('UPDATE', 'usuarios', $usuario->id, null, collect($d)->except('password')->all());

        return response()->json($usuario->fresh()->resumen() + ['activo' => $usuario->fresh()->activo]);
    }
}
