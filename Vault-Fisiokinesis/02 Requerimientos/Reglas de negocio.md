---
tags: [requerimientos, reglas]
estado: valores por confirmar
---

# Reglas de negocio

Volver a [[00 Inicio]]

> [!warning] Los valores numéricos (minutos, horas, límites) son **propuestas**. Quedan configurables (tabla `configuracion`; los buffers en `modalidades.buffer_min`) y deben confirmarse con la clínica → [[Preguntas abiertas]].

### RN-01 Sin traslapes
Una cita no puede traslaparse con otra cita **activa** (`PROGRAMADA`, `CONFIRMADA`, `EN_CURSO`) del mismo:
- fisioterapeuta (incluyendo su buffer de traslado),
- consultorio (solo modalidad `CLINICA`),
- paciente.

Dos intervalos `[a1, a2)` y `[b1, b2)` se traslapan si `a1 < b2 AND b1 < a2`.

### RN-02 Dentro del horario laboral
La cita (con su buffer) debe caer completa dentro de un bloque de `horario_laboral` del fisioterapeuta y fuera de cualquier `ausencia`.

### RN-03 Duración
La duración por defecto la define el `servicio` (ej. 45 o 60 min). La recepción puede ajustarla en múltiplos de 15 min.

### RN-04 Buffer de traslado
- `DOMICILIO`: reservar **30 min** antes y después (configurable).
- `HOSPITAL`: reservar **20 min** antes y después.
- `CLINICA`: 0 min (opcional: 5 min de limpieza del consultorio).

### RN-05 Modalidad y consultorio
- `CLINICA` → `consultorio_id` obligatorio, `direccion_atencion` nula.
- `DOMICILIO` / `HOSPITAL` → `direccion_atencion` obligatoria, `consultorio_id` nulo, y el fisioterapeuta debe tener `atiende_domicilio = 1`.

### RN-06 Cancelación
- El paciente puede cancelar sin penalización hasta **24 h** antes.
- Una cancelación con menos de 24 h se registra en `cita_cancelaciones.es_tardia = 1` (sirve para reportes; no bloquea).

### RN-07 No-show automático
Si a los **20 min** de la hora de inicio no hay check-in, el sistema sugiere marcar `NO_ASISTIO`; al cierre del día marca automáticamente las citas que quedaron sin estado final.

### RN-08 Paciente con inasistencias repetidas
Con **3 no-shows en 90 días** (vista `v_paciente_inasistencias`) el paciente queda marcado y recepción ve una alerta al agendarlo (puede exigirse prepago, según la política de la clínica).

### RN-09 Sesiones del plan
- Las sesiones realizadas de un plan = citas `COMPLETADA` vinculadas (vista `v_plan_progreso`; no se guarda un contador).
- Al llegar a `sesiones_prescritas` se avisa al fisioterapeuta para cerrar o extender el plan.
- Un plan sin citas en **30 días** se marca *en riesgo de abandono* (aparece en reportes).

### RN-10 Estados de la cita
Ver la máquina de estados en [[Flujos#Estados de una cita]]. Transiciones válidas:

| Desde | Hacia |
|---|---|
| PENDIENTE_PAGO | PROGRAMADA (pago aprobado), CANCELADA, EXPIRADA (retención vencida) |
| PROGRAMADA | CONFIRMADA, CANCELADA, REPROGRAMADA, NO_ASISTIO, EN_CURSO |
| CONFIRMADA | EN_CURSO, CANCELADA, REPROGRAMADA, NO_ASISTIO |
| EN_CURSO | COMPLETADA |
| COMPLETADA, CANCELADA, NO_ASISTIO, REPROGRAMADA, EXPIRADA | — (estados finales) |

Las transiciones se guardan como datos en `transiciones_estado_cita` ([[Esquema de base de datos]]).

Reprogramar = marcar la cita original `REPROGRAMADA` y crear una nueva con `cita_origen_id`.

### RN-11 Recordatorios
Se envían 24 h y 2 h antes, solo a citas `PROGRAMADA`/`CONFIRMADA` y solo entre 7:00 y 20:00; si el horario cae fuera, se adelanta.

### RN-12 Pagos y paquetes
- Un paquete de N sesiones se consume 1 por cita completada (o por no-show, si así lo define la clínica).
- Los paquetes vencen a los **90 días** (configurable).
- Moneda: quetzales (GTQ), 2 decimales.

### RN-13 Notas de evolución
- Solo el fisioterapeuta que atendió puede crear o editar la nota, y solo hasta **48 h** después; luego queda bloqueada (las correcciones se hacen con un adendum).

### RN-14 Borrado
No se eliminan físicamente pacientes, citas, notas ni pagos: se usa borrado lógico (`activo = 0` / `deleted_at`) por trazabilidad.

### RN-15 Retención por pago en línea
Al elegir "pagar ahora", la cita se crea en `PENDIENTE_PAGO` con `reserva_expira_en = ahora + 10 min`. Mientras no expire **ocupa la agenda** (nadie más puede tomar ese horario). Un job cada minuto pasa a `EXPIRADA` las retenciones vencidas y marca su orden como `EXPIRADA`.

### RN-16 Elección de fisioterapeuta y recargo
- **"Cualquier fisioterapeuta":** sin recargo; el sistema asigna al fisio con **menor número de citas ese día** entre los que ofrecen el servicio, aceptan reservas en línea y están libres (desempate: id menor).
- **Fisioterapeuta específico:** se agrega a la orden una línea `RECARGO_ELECCION_FISIO` con la tarifa vigente de ese fisio (`v_tarifa_eleccion_vigente`; puede ser Q0).
- En recepción aplica igual: si el paciente pide a alguien en particular, se marca `fisio_elegido`.
- Las sesiones de seguimiento de un plan con su fisio responsable **no** generan recargo (decisión a validar con la clínica).

### RN-17 Ventana de reserva en el portal
- Mínimo **2 h** y máximo **60 días** de anticipación.
- Solo servicios con `reservable_online = 1` y fisios con `acepta_reserva_online = 1`.
- Máximo **3 citas futuras activas** por paciente desde el portal (evita acaparar horarios).
- La evaluación inicial es obligatoria antes de reservar sesiones de seguimiento (a validar con la clínica).

### RN-18 Pago en línea simulado
- Es **opcional**: el paciente siempre puede elegir "pagar en la clínica".
- La pasarela es un **simulador**: no hay cobros reales y la pantalla lo indica.
- Nunca se guarda el número completo de la tarjeta ni el CVV; solo la marca, los últimos 4 dígitos, el titular y el código de respuesta.
- Respuestas según las tarjetas de prueba ([[Módulos del sistema#M09 + M10 · Reserva y pago (portal)]]).
- Se permiten 3 intentos por retención; luego se sugiere pagar en la clínica.

### RN-19 Descansos y horario laboral
- Un fisio puede tener varios bloques por día; los descansos deben caer dentro de su bloque y no traslaparse.
- Ninguna cita (incluido su buffer) puede cruzar un descanso.
- Los cambios de horario se registran con nueva vigencia (`vigente_desde`); no se edita el pasado.

### RN-20 Feriados y horario de la clínica
- En un feriado con `cierra_clinica = 1` no se ofrecen horarios.
- Los horarios de los fisios deben quedar dentro del horario de apertura de la clínica.

### RN-21 Reembolso simulado
Cancelar a tiempo (RN-06) una cita pagada en línea genera un pago `REEMBOLSADO` y una transacción simulada de tipo `REEMBOLSO`. La cancelación tardía no se reembolsa (política a confirmar).

### RN-22 Precios históricos
El precio y el recargo se copian a `orden_detalles.precio_unitario` al crear la orden; un cambio posterior de tarifas no altera órdenes existentes.
