---
tags: [diseño, base-de-datos, er]
version: 0.2
---

# Modelo de datos (v0.2)

Volver a [[00 Inicio]] · DDL: [[Esquema de base de datos]] · Justificación: [[Análisis crítico del modelo v0.1]]

El modelo tiene 61 tablas, así que el ER se divide en **5 vistas por dominio**. Las entidades que se repiten entre diagramas (`PERSONAS`, `CITAS`, `PACIENTES`) son las mismas.

## 1 · Personas, usuarios y roles
```mermaid
erDiagram
    TIPOS_DOCUMENTO ||--o{ PERSONAS : identifica
    PERSONAS ||--o{ PERSONA_CONTACTOS : tiene
    PERSONAS ||--o{ DIRECCIONES : tiene
    MUNICIPIOS ||--o{ DIRECCIONES : ubica
    DEPARTAMENTOS ||--o{ MUNICIPIOS : contiene
    PERSONAS ||--o| USUARIOS : "accede como"
    USUARIOS ||--o{ USUARIO_ROL : tiene
    ROLES ||--o{ USUARIO_ROL : asignado
    USUARIOS ||--o{ DISPOSITIVOS_PUSH : registra
    PERSONAS ||--o| PACIENTES : "es"
    PERSONAS ||--o| FISIOTERAPEUTAS : "es"

    PERSONAS {
        bigint id PK
        varchar nombres
        varchar apellidos
        varchar tipo_documento FK
        varchar numero_documento
        date fecha_nacimiento
    }
    USUARIOS {
        bigint id PK
        bigint persona_id FK "unique"
        varchar email "login, unique"
        varchar password_hash
    }
    USUARIO_ROL {
        bigint usuario_id PK
        varchar rol PK
    }
```

## 2 · Personal, horarios y tarifas
```mermaid
erDiagram
    FISIOTERAPEUTAS ||--o{ FISIOTERAPEUTA_ESPECIALIDAD : tiene
    ESPECIALIDADES ||--o{ FISIOTERAPEUTA_ESPECIALIDAD : clasifica
    FISIOTERAPEUTAS ||--o{ FISIOTERAPEUTA_SERVICIO : ofrece
    SERVICIOS ||--o{ FISIOTERAPEUTA_SERVICIO : "ofrecido por"
    FISIOTERAPEUTAS ||--o{ TARIFAS_ELECCION_FISIO : cobra
    FISIOTERAPEUTAS ||--o{ HORARIOS_LABORALES : trabaja
    HORARIOS_LABORALES ||--o{ DESCANSOS : incluye
    FISIOTERAPEUTAS ||--o{ FISIOTERAPEUTA_AUSENCIAS : registra
    TIPOS_AUSENCIA ||--o{ FISIOTERAPEUTA_AUSENCIAS : clasifica
    CONSULTORIOS ||--o{ CONSULTORIO_BLOQUEOS : bloquea
    SERVICIOS ||--o{ SERVICIO_MODALIDAD : "se ofrece en"
    MODALIDADES ||--o{ SERVICIO_MODALIDAD : permite
    SERVICIO_MODALIDAD ||--o{ SERVICIO_PRECIOS : "tiene precio"

    HORARIOS_LABORALES {
        bigint id PK
        bigint fisioterapeuta_id FK
        tinyint dia_semana "1-7"
        time hora_inicio
        time hora_fin
        date vigente_desde
        date vigente_hasta
    }
    DESCANSOS {
        bigint id PK
        bigint horario_laboral_id FK
        time hora_inicio
        time hora_fin
    }
    TARIFAS_ELECCION_FISIO {
        int id PK
        bigint fisioterapeuta_id FK
        decimal monto
        date vigente_desde
    }
    SERVICIO_PRECIOS {
        int id PK
        smallint servicio_id FK
        varchar modalidad FK
        decimal precio
        date vigente_desde
    }
```

## 3 · Pacientes y agenda
```mermaid
erDiagram
    PACIENTES ||--o{ CONTACTOS_EMERGENCIA : tiene
    PACIENTES ||--o{ PACIENTE_CONDICIONES : presenta
    PACIENTES ||--o{ ARCHIVOS_PACIENTE : adjunta
    PACIENTES ||--o{ CONSENTIMIENTOS : acepta
    PACIENTES ||--o{ PLANES_TRATAMIENTO : recibe
    FISIOTERAPEUTAS ||--o{ PLANES_TRATAMIENTO : dirige
    PACIENTES ||--o{ CITAS : reserva
    FISIOTERAPEUTAS ||--o{ CITAS : atiende
    SERVICIO_MODALIDAD ||--o{ CITAS : "tipo y modalidad"
    PLANES_TRATAMIENTO |o--o{ CITAS : agrupa
    CONSULTORIOS |o--o{ CITAS : "lugar clínica"
    DIRECCIONES |o--o{ CITAS : "lugar domicilio"
    CENTROS_HOSPITALARIOS |o--o{ CITAS : "lugar hospital"
    ESTADOS_CITA ||--o{ CITAS : "estado actual"
    ESTADOS_CITA ||--o{ TRANSICIONES_ESTADO_CITA : permite
    CITAS |o--o{ CITAS : "reprogramada de"
    CITAS ||--o| CITA_CANCELACIONES : "si se cancela"
    MOTIVOS_CANCELACION ||--o{ CITA_CANCELACIONES : motivo
    CITAS ||--o| CITA_ASISTENCIAS : "si llega"
    CITAS ||--o{ CITA_HISTORIAL : registra
    PACIENTES ||--o{ LISTA_ESPERA : espera

    CITAS {
        bigint id PK
        char codigo_reserva "unique"
        bigint paciente_id FK
        bigint fisioterapeuta_id FK
        smallint servicio_id FK
        varchar modalidad FK
        smallint consultorio_id FK "si CLINICA"
        bigint direccion_id FK "si DOMICILIO"
        smallint centro_hospitalario_id FK "si HOSPITAL"
        datetime inicio "UTC"
        datetime fin "UTC"
        datetime bloqueo_inicio "generada"
        datetime bloqueo_fin "generada"
        varchar estado FK
        enum canal_reserva "RECEPCION | PORTAL"
        bool fisio_elegido "genera recargo"
        datetime reserva_expira_en "si PENDIENTE_PAGO"
    }
```

## 4 · Registro clínico
```mermaid
erDiagram
    CITAS ||--o| NOTAS_EVOLUCION : genera
    NOTAS_EVOLUCION ||--o{ NOTA_TECNICA : usa
    TECNICAS ||--o{ NOTA_TECNICA : aplicada
    NOTAS_EVOLUCION ||--o{ NOTAS_ADENDUM : corrige
    NOTAS_EVOLUCION ||--o{ NOTA_EJERCICIOS : prescribe
    EJERCICIOS ||--o{ NOTA_EJERCICIOS : incluido
    CITAS ||--o| ENCUESTAS_SATISFACCION : evalua

    NOTAS_EVOLUCION {
        bigint id PK
        bigint cita_id FK "unique"
        tinyint eva_inicial "0-10"
        tinyint eva_final "0-10"
        text observaciones
        datetime bloqueada_at
    }
```

## 5 · Finanzas y pago en línea simulado
```mermaid
erDiagram
    PACIENTES ||--o{ ORDENES : debe
    ORDENES ||--|{ ORDEN_DETALLES : contiene
    CITAS |o--o{ ORDEN_DETALLES : "sesión o recargo"
    PAQUETES ||--o{ PAQUETES_PACIENTE : "vendido como"
    PACIENTES ||--o{ PAQUETES_PACIENTE : compra
    PAQUETES_PACIENTE |o--o{ ORDEN_DETALLES : "se cobra en"
    PAQUETES_PACIENTE ||--o{ PAQUETE_CONSUMOS : consume
    CITAS ||--o| PAQUETE_CONSUMOS : "usa sesión de"
    ORDENES ||--o{ PAGOS : "se paga con"
    METODOS_PAGO ||--o{ PAGOS : metodo
    PAGOS ||--o{ TRANSACCIONES_SIMULADAS : "registra intento"

    ORDEN_DETALLES {
        bigint id PK
        bigint orden_id FK
        enum concepto "SESION | RECARGO_ELECCION_FISIO | PAQUETE | DESCUENTO"
        bigint cita_id FK
        bigint paquete_paciente_id FK
        decimal precio_unitario "snapshot"
    }
    PAGOS {
        bigint id PK
        bigint orden_id FK
        varchar metodo FK
        decimal monto
        enum estado
    }
    TRANSACCIONES_SIMULADAS {
        bigint id PK
        bigint pago_id FK
        enum marca
        char ultimos4
        enum resultado
        varchar codigo_respuesta
    }
```

## Cómo se cobra una reserva con fisio elegido (ejemplo)
Paciente reserva *Sesión de fisioterapia* en clínica con la Lic. Ana (recargo Q50) y paga en línea:

| Tabla | Fila |
|---|---|
| `citas` | estado `PENDIENTE_PAGO`, `fisio_elegido = 1`, `reserva_expira_en = ahora + 10 min` |
| `ordenes` | `ORD-2026-000045`, estado `ABIERTA`, canal `PORTAL` |
| `orden_detalles` | `SESION` Q250.00 · `RECARGO_ELECCION_FISIO` Q50.00 |
| `pagos` | `TARJETA_ONLINE` Q300.00 → `APROBADO` |
| `transacciones_simuladas` | VISA ···4242, `00`, autorización `A1B2C3` |
| `citas` | estado → `PROGRAMADA` (+ fila en `cita_historial`) |
| `v_orden_saldo` | total 300 · pagado 300 · saldo **0** |
