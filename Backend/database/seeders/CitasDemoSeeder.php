<?php

namespace Database\Seeders;

use App\Exceptions\ApiException;
use App\Services\CitaService;
use App\Services\OrdenService;
use App\Services\PersonaService;
use App\Support\Tiempo;
use Carbon\CarbonImmutable;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

/**
 * Agenda de DEMOSTRACIÓN relativa a hoy (personas ficticias): citas pasadas completadas con
 * nota y pago, algunas inasistencias, citas de hoy y de los próximos días, una reserva del
 * portal pendiente de pago. Se crea con los servicios reales, así respeta horarios y reglas.
 * No corre en las pruebas automáticas (ver DatabaseSeeder).
 */
class CitasDemoSeeder extends Seeder
{
    private const PACIENTES = [
        ['Lucía', 'Morales Demo', '5511-2301', 'Lumbalgia mecánica'],
        ['Andrés', 'Castillo Demo', '5511-2302', 'Esguince de tobillo grado II'],
        ['Gabriela', 'Herrera Demo', '5511-2303', 'Cervicalgia'],
        ['José', 'Ramírez Demo', '5511-2304', 'Post operatorio de rodilla (LCA)'],
        ['Valeria', 'Gómez Demo', '5511-2305', 'Tendinitis del manguito rotador'],
        ['Ricardo', 'Pineda Demo', '5511-2306', 'Fascitis plantar'],
        ['Sofía', 'Méndez Demo', '5511-2307', 'Rehabilitación post ACV'],
        ['Fernando', 'López Demo', '5511-2308', 'Epicondilitis lateral'],
    ];

    public function run(CitaService $citas, OrdenService $ordenes, PersonaService $personas): void
    {
        // Los datos de demo no mandan correos ni avisos en tiempo real
        config(['mail.default' => 'array', 'broadcasting.default' => 'null']);

        $recepcion = DB::table('usuarios')->where('email', 'recepcion@fisioagenda.test')->value('id');
        $fisios = DB::table('fisioterapeutas as f')->join('usuarios as u', 'u.persona_id', '=', 'f.persona_id')
            ->pluck('u.id', 'f.id');   // fisio_id => usuario_id
        $fisioIds = $fisios->keys()->values();

        $pacientes = collect(self::PACIENTES)->map(function ($p) use ($personas) {
            $persona = $personas->crearPersona(['nombres' => $p[0], 'apellidos' => $p[1], 'telefono' => $p[2]]);

            return $personas->crearPaciente($persona, 'RECEPCION', ['diagnostico_referencia' => $p[3]])->id;
        });
        $pacientes->prepend(DB::table('pacientes')->where('codigo_expediente', 'FK-000001')->value('id'));

        $hoy = CarbonImmutable::parse(Tiempo::hoyLocal(), Tiempo::ZONA);
        $horas = ['08:00', '09:00', '10:00', '11:00', '14:00', '15:00', '16:00'];
        $tecnicas = DB::table('tecnicas')->pluck('id');
        $n = 0;

        // Del día -10 al día +6
        for ($d = -10; $d <= 6; $d++) {
            $fecha = $hoy->addDays($d);
            foreach ($fisioIds as $fi => $fisioId) {
                foreach ($horas as $hi => $hora) {
                    // Densidad variable: ~45 % de los huecos ocupados, distinto por fisio y día
                    if ((($d + 20) * 7 + $fi * 3 + $hi * 5) % 11 > 4) {
                        continue;
                    }
                    $pacienteId = $pacientes[($n + $fi) % $pacientes->count()];
                    $inicio = CarbonImmutable::parse("{$fecha->toDateString()} {$hora}", Tiempo::ZONA)->utc();
                    try {
                        $cita = $citas->crear([
                            'paciente_id' => $pacienteId,
                            'servicio_id' => [2, 2, 1, 3, 4][$n % 5],
                            'modalidad' => 'CLINICA',
                            'fisioterapeuta_id' => $fisioId,
                            'fisio_elegido' => $n % 3 === 0,
                            'inicio' => $inicio->toIso8601ZuluString(),
                        ], $recepcion, $n % 4 === 0 ? 'PORTAL' : 'RECEPCION');
                    } catch (ApiException) {
                        continue;   // fuera de horario, almuerzo, servicio no ofrecido, feriado…
                    }
                    $n++;
                    $this->avanzar($cita, $inicio, $fisios[$fisioId], $recepcion, $tecnicas, $n, $citas, $ordenes);
                }
            }
        }

        // Una reserva del portal esperando pago (aparece en alertas)
        $manana = $hoy->addDays(1);
        try {
            $citas->crear([
                'paciente_id' => $pacientes[0], 'servicio_id' => 2, 'modalidad' => 'CLINICA',
                'fisioterapeuta_id' => $fisioIds[1] ?? $fisioIds[0], 'fisio_elegido' => true,
                'inicio' => CarbonImmutable::parse("{$manana->toDateString()} 17:00", Tiempo::ZONA)->utc()->toIso8601ZuluString(),
                'estado' => 'PENDIENTE_PAGO',
                'reserva_expira_en' => Tiempo::db(Tiempo::ahora()->addMinutes(10)),
            ], DB::table('usuarios')->where('email', 'paciente@fisioagenda.test')->value('id'), 'PORTAL');
        } catch (ApiException) {
            // sin hueco: no pasa nada
        }

        // Un plan de tratamiento activo para la paciente del portal, con sus sesiones
        $fisioPlan = $fisioIds[0];
        $planId = DB::table('planes_tratamiento')->insertGetId([
            'paciente_id' => $pacientes[0], 'fisioterapeuta_id' => $fisioPlan, 'diagnostico' => 'Lumbalgia mecánica',
            'objetivo' => 'Reducir el dolor y recuperar la movilidad lumbar', 'sesiones_prescritas' => 10,
            'estado' => 'ACTIVO', 'fecha_inicio' => $hoy->subDays(10)->toDateString(), 'created_at' => now(), 'updated_at' => now(),
        ]);
        DB::table('citas')->where('paciente_id', $pacientes[0])->where('fisioterapeuta_id', $fisioPlan)->update(['plan_id' => $planId]);
    }

    /** Lleva la cita al estado que le corresponde según su fecha. */
    private function avanzar(object $cita, CarbonImmutable $inicio, int $fisioUsuario, int $recepcion, $tecnicas, int $n, CitaService $citas, OrdenService $ordenes): void
    {
        $ahora = Tiempo::ahora();
        $finCita = $inicio->addMinutes(60);

        if ($finCita < $ahora) {
            if ($n % 9 === 0) {
                $citas->transicionar($cita->id, 'NO_ASISTIO', $recepcion, 'No se presentó');

                return;
            }
            if ($n % 13 === 0) {
                $citas->cancelar($cita->id, 1, 'PACIENTE', 'Demo: canceló', $recepcion);

                return;
            }
            $citas->checkIn($cita->id, $recepcion);
            $citas->transicionar($cita->id, 'EN_CURSO', $fisioUsuario, 'Atención iniciada');
            $citas->transicionar($cita->id, 'COMPLETADA', $fisioUsuario, 'Atención finalizada');
            DB::table('cita_asistencias')->where('cita_id', $cita->id)->update([
                'inicio_real' => Tiempo::db($inicio), 'fin_real' => Tiempo::db($finCita),
            ]);
            $eva = 3 + ($n % 5);
            $notaId = DB::table('notas_evolucion')->insertGetId([
                'cita_id' => $cita->id, 'eva_inicial' => min(10, $eva + 2), 'eva_final' => $eva,
                'observaciones' => 'Buena tolerancia al tratamiento. Mejora progresiva del rango de movimiento.',
                'indicaciones' => 'Ejercicios en casa 2 veces al día y aplicar calor local 15 min.',
                'created_at' => Tiempo::db($finCita), 'updated_at' => Tiempo::db($finCita),
            ]);
            foreach ($tecnicas->slice($n % 10, 3) as $t) {
                DB::table('nota_tecnica')->insert(['nota_id' => $notaId, 'tecnica_id' => $t]);
            }
            if ($n % 5 !== 0 && ($ordenId = $ordenes->ordenDeCita($cita->id))) {
                $saldo = (float) $ordenes->saldo($ordenId)->saldo;
                DB::table('pagos')->insert([
                    'orden_id' => $ordenId, 'metodo' => ['EFECTIVO', 'TARJETA_POS', 'TRANSFERENCIA'][$n % 3], 'monto' => $saldo,
                    'estado' => 'APROBADO', 'registrado_por' => $recepcion, 'pagado_at' => Tiempo::db($finCita),
                    'created_at' => Tiempo::db($finCita), 'updated_at' => Tiempo::db($finCita),
                ]);
            }

            return;
        }

        if ($inicio <= $ahora) {   // en este momento
            $citas->checkIn($cita->id, $recepcion);
            $citas->transicionar($cita->id, 'EN_CURSO', $fisioUsuario, 'Atención iniciada');

            return;
        }

        if ($n % 3 === 0) {
            $citas->transicionar($cita->id, 'CONFIRMADA', $recepcion, 'Confirmada por teléfono');
        }
    }
}
