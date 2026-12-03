---
tags: [gestion, metricas, calidad, rubrica]
---

# Métricas de calidad

Volver a [[00 Inicio]] · RNF: [[Requerimientos no funcionales]]

Hay dos tipos de métricas: las de **éxito del producto** (¿el sistema resolvió la [[Problemática]]?) y las de **calidad del software** (¿está bien construido?). Las tres primeras son las métricas principales que pide la rúbrica.

## Métricas principales

### 1. Tasa de inasistencia (no-show)
| | |
|---|---|
| **Qué mide** | Porcentaje de citas a las que el paciente no llegó ni canceló |
| **Fórmula** | `citas NO_ASISTIO ÷ (citas COMPLETADA + NO_ASISTIO) × 100` en un periodo |
| **Fuente** | Tabla `citas` (vista `v_paciente_inasistencias` para el detalle) |
| **Línea base** | Se obtiene en la entrevista con la clínica (estimado actual) |
| **Meta** | **≤ 10 %** a los 3 meses de uso, o bajar al menos **30 %** respecto de la línea base |
| **Frecuencia** | Mensual, en el dashboard (M03) |
| **Relación** | Problema P2 · RF-29 (recordatorios) · RN-08 |

### 2. Ocupación de la agenda
| | |
|---|---|
| **Qué mide** | Qué tanto se aprovechan las horas disponibles de los fisioterapeutas |
| **Fórmula** | `Σ minutos de citas (PROGRAMADA, CONFIRMADA, EN_CURSO, COMPLETADA) ÷ Σ minutos laborales (bloques − descansos − ausencias − feriados) × 100` |
| **Fuente** | `citas`, `horarios_laborales`, `descansos`, `fisioterapeuta_ausencias`, `feriados` |
| **Meta** | **≥ 75 %** semanal por fisioterapeuta |
| **Frecuencia** | Semanal, por fisio y por consultorio |
| **Relación** | Problemas P1 y P7 · RF-32 · RF-51 |

### 3. Tiempo para agendar una cita
| | |
|---|---|
| **Qué mide** | Eficiencia de la interfaz para recepción y para el paciente |
| **Fórmula** | Tiempo desde abrir "Nueva cita" (o "Reservar" en el portal) hasta la confirmación. Se mide con eventos en la app (`reserva_iniciada` → `reserva_confirmada`) y con pruebas de usabilidad cronometradas con 5 usuarios |
| **Meta** | Recepción: **≤ 60 s** para un paciente existente (RNF-11). Portal: **≤ 2 min** de principio a fin, con **≥ 80 %** de tareas completadas sin ayuda |
| **Frecuencia** | En cada prueba de usabilidad (Sprint 6) y luego mensual |
| **Relación** | Problema P6 · RNF-11 |

## Métricas complementarias
| Métrica | Fórmula | Meta |
|---|---|---|
| % de reservas por el portal | `citas canal PORTAL ÷ total citas × 100` | ≥ 30 % al tercer mes |
| % de pagos en línea (simulados) aprobados | `pagos APROBADO ÷ intentos × 100` | Indicador de UX del checkout (no hay meta comercial) |
| Retenciones expiradas | `citas EXPIRADA ÷ citas que iniciaron pago × 100` | ≤ 15 % (si es mayor, el checkout es confuso) |
| Satisfacción | Promedio de `encuestas_satisfaccion.puntuacion` | ≥ 4.5 / 5 |
| NPS | `% promotores (9–10) − % detractores (0–6)` | ≥ 50 |
| Abandono de planes | `planes ABANDONADO ÷ planes cerrados × 100` | ≤ 20 % |

## Métricas de calidad del software
| Métrica | Cómo se mide | Meta |
|---|---|---|
| Tiempo de respuesta p95 | Pruebas de carga (k6 o JMeter) sobre `/disponibilidad` y `/citas` | < 1 s (RNF-01) |
| Cobertura de pruebas | `php artisan test --coverage` y `flutter test --coverage` en la lógica de dominio | ≥ 60 % |
| Densidad de defectos | Defectos encontrados en QA ÷ nº de RF implementados | ≤ 0.5 por RF |
| Dobles reservas | Prueba de concurrencia: 50 solicitudes simultáneas al mismo horario | **0** citas traslapadas |
| Errores en producción | Excepciones 5xx por cada 1,000 peticiones (log de Laravel) | < 1 |
