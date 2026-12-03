---
tags: [diseño, uml, actividades]
---

# Flujos (diagramas de actividad y estados)

Volver a [[00 Inicio]] · Casos de uso: [[Casos de uso]]

## Estados de una cita
```mermaid
stateDiagram-v2
    [*] --> PROGRAMADA: crear (recepción o portal + pagar en clínica)
    [*] --> PENDIENTE_PAGO: portal + pagar ahora
    PENDIENTE_PAGO --> PROGRAMADA: pago simulado aprobado
    PENDIENTE_PAGO --> EXPIRADA: 10 min sin pagar
    PENDIENTE_PAGO --> CANCELADA: paciente desiste
    PROGRAMADA --> CONFIRMADA: paciente confirma
    PROGRAMADA --> EN_CURSO: check-in + iniciar
    CONFIRMADA --> EN_CURSO: check-in + iniciar
    EN_CURSO --> COMPLETADA: finalizar + nota
    PROGRAMADA --> CANCELADA: cancelar
    CONFIRMADA --> CANCELADA: cancelar
    PROGRAMADA --> REPROGRAMADA: reprogramar (crea nueva)
    CONFIRMADA --> REPROGRAMADA: reprogramar (crea nueva)
    PROGRAMADA --> NO_ASISTIO: sin check-in (RN-07)
    CONFIRMADA --> NO_ASISTIO: sin check-in (RN-07)
    COMPLETADA --> [*]
    CANCELADA --> [*]
    REPROGRAMADA --> [*]
    NO_ASISTIO --> [*]
    EXPIRADA --> [*]
```

## Reserva y pago desde el portal (CU-15 + CU-16)
Ver el flujo completo en [[Módulos del sistema#M09 + M10 · Reserva y pago (portal)]].

```mermaid
sequenceDiagram
    actor P as Paciente
    participant App as Flutter (portal)
    participant API as Laravel API
    participant DB as SQLite
    participant SIM as Simulador de pasarela
    P->>App: elige servicio, fisio (o cualquiera), horario
    App->>API: POST /portal/reservas {servicio, modalidad, fisio?, inicio, pago: ONLINE}
    API->>DB: TX: lockForUpdate + validar disponibilidad
    API->>DB: cita PENDIENTE_PAGO (expira +10 min) + orden + detalles (sesión, recargo)
    API-->>App: 201 {citaId, ordenId, total, expiraEn}
    P->>App: datos de tarjeta de prueba
    App->>API: POST /portal/ordenes/{id}/pagar {numero, vence, cvv, titular}
    API->>SIM: autorizar(monto, tarjeta)
    SIM-->>API: {resultado, codigo, autorizacion}
    API->>DB: pago + transaccion_simulada (solo últimos 4)
    alt aprobada
        API->>DB: cita → PROGRAMADA + historial + notificación
        API-->>App: 200 comprobante
    else rechazada
        API-->>App: 402 {codigo: 51, mensaje}
    end
```

## Agendar cita (CU-06)
```mermaid
flowchart TD
    I([Inicio]) --> B[Buscar paciente]
    B --> E{¿Existe?}
    E -- No --> R[Registrar paciente] --> S
    E -- Sí --> AL{¿Alerta de inasistencias?}
    AL -- Sí --> AV[Mostrar alerta / pedir prepago] --> S
    AL -- No --> S[Elegir servicio y modalidad]
    S --> M{¿Modalidad?}
    M -- Clínica --> F[Elegir fisioterapeuta o 'cualquiera']
    M -- Domicilio/Hospital --> D[Capturar dirección<br/>filtrar fisios que van a domicilio] --> F
    F --> H[Sistema muestra horarios libres]
    H --> SEL[Seleccionar horario]
    SEL --> V{Validar RN-01..RN-05<br/>en transacción}
    V -- Choque --> ALT[Mostrar conflicto + 3 alternativas] --> SEL
    V -- OK --> G[Guardar cita PROGRAMADA]
    G --> REC[Programar recordatorios 24 h / 2 h]
    REC --> N[Notificar al fisioterapeuta]
    N --> FIN([Fin])
```

## Atención de la sesión (CU-08 + CU-09)
```mermaid
flowchart TD
    I([Hora de la cita]) --> L{¿Paciente llegó<br/>antes de 20 min?}
    L -- No --> NS[Marcar NO_ASISTIO] --> CNT[Contar no-shows<br/>¿≥3 en 90 días? → alerta] --> FIN([Fin])
    L -- Sí --> CI[Recepción: check-in]
    CI --> AB[Fisio abre la ficha: antecedentes, plan, EVA previa]
    AB --> INI[Iniciar atención → EN_CURSO]
    INI --> EV1[Registrar EVA inicial]
    EV1 --> TR[Aplicar tratamiento / seleccionar técnicas]
    TR --> EV2[Registrar EVA final, observaciones e indicaciones]
    EV2 --> FN[Finalizar → COMPLETADA]
    FN --> PL{¿Tiene plan?}
    PL -- No --> PG
    PL -- Sí --> SUM[sesiones_realizadas + 1]
    SUM --> ULT{¿Alcanzó las prescritas?}
    ULT -- Sí --> CER[Proponer cerrar o extender el plan] --> PG
    ULT -- No --> PG{¿Pago pendiente?}
    PG -- Sí --> PAY[Recepción registra pago<br/>o consume paquete] --> FIN
    PG -- No --> FIN
```

## Job de recordatorios (CU-12)
```mermaid
flowchart TD
    T([Cada 5 min]) --> Q[Buscar recordatorios PENDIENTE<br/>con programado_para ≤ ahora]
    Q --> X{¿Hay?}
    X -- No --> FIN([Fin])
    X -- Sí --> C{¿Cita sigue activa?}
    C -- No --> CAN[Marcar CANCELADO] --> Q
    C -- Sí --> SEND[Enviar por canal<br/>con enlace confirmar/cancelar]
    SEND --> OK{¿Éxito?}
    OK -- Sí --> ENV[Marcar ENVIADO] --> Q
    OK -- No --> INT{¿intentos menor a 3?}
    INT -- Sí --> RE[intentos + 1, reintentar en 10 min] --> Q
    INT -- No --> FAIL[Marcar FALLIDO + avisar a recepción] --> Q
```
