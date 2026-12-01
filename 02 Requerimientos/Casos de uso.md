---
tags: [requerimientos, casos-de-uso, uml]
---

# Casos de uso

Volver a [[00 Inicio]] · Actores: [[Actores y roles]]

## Diagrama general
```mermaid
flowchart LR
    A((Administrador))
    R((Recepcionista))
    F((Fisioterapeuta))
    P((Paciente<br/>fase 2))
    S((Sistema<br/>planificador))

    subgraph FisioAgenda
        CU01([CU-01 Iniciar sesión])
        CU02([CU-02 Gestionar usuarios])
        CU03([CU-03 Gestionar catálogos])
        CU04([CU-04 Gestionar horarios y ausencias])
        CU05([CU-05 Registrar paciente])
        CU06([CU-06 Agendar cita])
        CU07([CU-07 Reprogramar / cancelar cita])
        CU08([CU-08 Registrar llegada / no-show])
        CU09([CU-09 Atender y registrar evolución])
        CU10([CU-10 Gestionar plan de tratamiento])
        CU11([CU-11 Registrar pago])
        CU12([CU-12 Enviar recordatorios])
        CU13([CU-13 Consultar reportes])
        CU14([CU-14 Ver mis citas / confirmar])
        CU15([CU-15 Reservar cita en el portal])
        CU16([CU-16 Pagar en línea simulado])
        CU17([CU-17 Ver dashboard])
        CUv([Validar disponibilidad])
    end

    A --- CU02 & CU03 & CU04 & CU13
    R --- CU05 & CU06 & CU07 & CU08 & CU11 & CU04
    F --- CU09 & CU10 & CU08
    P --- CU14 & CU15
    CU15 -. extend .-> CU16
    CU15 -. include .-> CUv
    A & R & F --- CU17
    S --- CU12
    A & R & F --- CU01
    CU06 -. include .-> CUv
    CU07 -. include .-> CUv
```

## Especificación de casos de uso principales

### CU-06 Agendar cita
| Campo | Detalle |
|---|---|
| Actor principal | Recepcionista |
| Precondición | Sesión iniciada; paciente registrado (si no, se incluye CU-05) |
| Disparador | Un paciente pide cita por teléfono, WhatsApp o en persona |
| Postcondición | Cita en estado `PROGRAMADA`; recordatorios programados; fisioterapeuta notificado |
| RF | RF-13, RF-14, RF-15, RF-16, RF-29, RF-30 |

**Flujo principal**
1. La recepcionista busca al paciente (RF-05).
2. Selecciona el servicio; el sistema propone la duración.
3. Selecciona la modalidad (clínica / domicilio / hospital).
4. Opcionalmente elige un fisioterapeuta; el sistema muestra los próximos horarios libres (RF-15).
5. Elige el horario; si es en clínica, el sistema asigna un consultorio libre (editable).
6. El sistema valida las reglas [[Reglas de negocio#RN-01 Sin traslapes|RN-01]], RN-02, RN-04 y RN-05.
7. La recepcionista confirma; el sistema guarda la cita y programa los recordatorios.

**Flujos alternos**
- 6a. Hay choque → el sistema indica con qué recurso choca y sugiere 3 alternativas.
- 3a. Domicilio → pide dirección y referencia y filtra a los fisioterapeutas con `atiende_domicilio`.
- 1a. Paciente marcado por inasistencias (RN-08) → se muestra una alerta.
- 4a. Cita recurrente (RF-20) → se repite la validación por cada ocurrencia y se informan las que fallan.

### CU-09 Atender y registrar evolución
| Campo | Detalle |
|---|---|
| Actor principal | Fisioterapeuta |
| Precondición | Cita con check-in (`PROGRAMADA`/`CONFIRMADA` → `EN_CURSO`) |
| Postcondición | Cita `COMPLETADA`, nota de evolución guardada, avance del plan actualizado |
| RF | RF-19, RF-23, RF-24 |

**Flujo principal**
1. El fisioterapeuta abre su agenda del día y selecciona la cita.
2. Ve el resumen del paciente (antecedentes, plan, últimas notas, gráfica de EVA).
3. Pulsa "Iniciar atención" → `EN_CURSO`.
4. Registra la EVA inicial, las técnicas aplicadas (selección múltiple del catálogo), las observaciones, las indicaciones y la EVA final.
5. Pulsa "Finalizar" → `COMPLETADA`; el plan suma una sesión (RN-09).

**Alternos**
- 5a. Es la última sesión del plan → el sistema propone cerrar o extender el plan.

### CU-07 Reprogramar / cancelar cita
1. La recepcionista abre la cita y elige *Reprogramar* o *Cancelar*.
2. Si reprograma: elige un nuevo horario → validación → la original pasa a `REPROGRAMADA` y se crea una nueva vinculada.
3. Si cancela: indica el motivo y quién cancela; el sistema calcula si fue `cancelacion_tardia` (RN-06).
4. Se cancelan o reprograman los recordatorios y se notifica al fisioterapeuta.

### CU-12 Enviar recordatorios (Sistema)
1. Cada 5 min un job busca recordatorios `PENDIENTE` con `programado_para <= ahora`.
2. Envía por el canal configurado y registra `ENVIADO` o `FALLIDO` (hasta 3 reintentos).

### CU-15 Reservar cita en el portal
| Campo | Detalle |
|---|---|
| Actor principal | Paciente |
| Precondición | Cuenta verificada; consentimientos aceptados (RF-61) |
| Postcondición | Cita `PROGRAMADA` (paga en clínica) o `PENDIENTE_PAGO` (paga ahora); orden creada |
| RF | RF-39 – RF-42, RF-44, RF-48 |

**Flujo principal**
1. El paciente elige el servicio y la modalidad; ve el precio vigente (RF-40).
2. Elige "cualquier fisioterapeuta" o uno específico; si elige uno, ve su perfil y el recargo (RF-41).
3. El sistema muestra los días con disponibilidad y los horarios libres (RF-42, RN-17).
4. El paciente elige un horario y ve el resumen: sesión + recargo = total.
5. Elige la forma de pago: **en la clínica** → cita `PROGRAMADA`; **ahora** → incluye CU-16.
6. El sistema asigna fisio (si eligió "cualquiera", RN-16), crea la cita y la orden en una transacción y envía la confirmación.

**Alternos**
- 3a. No hay horarios → ofrece unirse a la lista de espera (RF-21).
- 6a. Otro paciente tomó el horario segundos antes → 409, se recargan los horarios.
- 1a. El paciente ya tiene 3 citas futuras activas → se bloquea la reserva (RN-17).

### CU-16 Pagar en línea (simulado)
1. El sistema retiene el horario 10 min (RN-15) y muestra el formulario con el aviso "modo demostración".
2. El paciente ingresa una tarjeta de prueba; la app valida el formato (Luhn, vencimiento, CVV).
3. El backend llama al simulador y registra el pago y la transacción (solo últimos 4 dígitos).
4. Aprobado → cita `PROGRAMADA`, comprobante y correo. Rechazado → mensaje con el motivo; hasta 3 intentos o cambiar a "pagar en la clínica".
5. Si vence la retención → cita `EXPIRADA`, horario liberado.

### CU-17 Ver dashboard
El usuario de la clínica entra y ve los KPIs de su rol ([[Módulos del sistema#M03 · Dashboard]]); cada tarjeta lleva al detalle (agenda, cobros, reportes).

## Trazabilidad
| CU | RF |
|---|---|
| CU-01 | RF-01, RF-03 |
| CU-02 | RF-02 |
| CU-03 | RF-12 |
| CU-04 | RF-10, RF-11, RF-53, RF-54, RF-57 |
| CU-05 | RF-04, RF-05, RF-06, RF-08 |
| CU-06 | RF-13 – RF-16, RF-20, RF-52 |
| CU-07 | RF-17, RF-18 |
| CU-08 | RF-19 |
| CU-09 | RF-23, RF-24 |
| CU-10 | RF-22, RF-25 |
| CU-11 | RF-26 – RF-28 |
| CU-12 | RF-29 – RF-31 |
| CU-13 | RF-32 – RF-35 |
| CU-14 | RF-37, RF-38, RF-43 |
| CU-15 | RF-39 – RF-42, RF-44, RF-48 |
| CU-16 | RF-45 – RF-47, RF-50 |
| CU-17 | RF-51 |
