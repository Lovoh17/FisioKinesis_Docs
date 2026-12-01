---
tags: [gestion, roadmap]
version: 1.0
---

# Roadmap

Volver a [[00 Inicio]] · Detalle de tareas: [[Plan de trabajo]] · Alcance: [[Objetivos y alcance]]

Sprints de **2 semanas** (S0 de 1 semana). Las fechas son tentativas; ajustarlas a la fecha de entrega del curso.

```mermaid
gantt
    title FisioAgenda — cronograma
    dateFormat YYYY-MM-DD
    axisFormat %d/%m

    section Preparación
    S0 · Validar con la clínica, instalar, repo     :s0, 2026-12-07, 7d

    section Cimientos
    S1 · Auth, usuarios y roles (M01, M02)           :s1, after s0, 14d
    S2 · Catálogos, horarios y descansos, pacientes  :s2, after s1, 14d

    section Núcleo
    S3 · Motor de disponibilidad + calendario        :crit, s3, after s2, 14d
    S4 · Portal de reservas + pago simulado          :crit, s4, after s3, 14d

    section Operación
    S5 · Atención clínica + caja                     :s5, after s4, 14d
    S6 · Dashboard, notificaciones, auditoría        :s6, after s5, 14d

    section Cierre
    S7 · Reportes, extras, pruebas y despliegue      :crit, s7, after s6, 14d
```

## Hitos
| Hito | Fin de | Qué se puede mostrar |
|---|---|---|
| H1 · Repo y BD listos | S0 | Proyectos creados en los 3 equipos, `schema.sql` ejecutado |
| H2 · Entrar al sistema | S1 | Login por rol y registro de paciente |
| H3 · Clínica configurada | S2 | Horarios con descansos, catálogos y pacientes |
| H4 · **Agenda sin choques** | S3 | Calendario con arrastrar para reprogramar |
| H5 · **Reserva en línea** | S4 | Paciente reserva con o sin fisio elegido y paga (simulado) |
| H6 · Ciclo completo | S5 | Atender, registrar evolución, cobrar |
| H7 · Gestión | S6 | Dashboard y recordatorios automáticos |
| H8 · Entrega | S7 | Sistema desplegado, métricas medidas, demo |

## Versiones
| Versión | Incluye |
|---|---|
| **MVP (S0–S5)** | Todos los RF de prioridad **M**: auth, roles, horarios y descansos, pacientes, calendario, portal, pago simulado, atención, caja |
| **v1.0 (S6–S7)** | Dashboard completo, notificaciones, reportes, extras **S** (QR, lista de espera, ejercicios, encuesta) |
| **Futuro** | WhatsApp oficial, pasarela de pago real, FEL, multisede, cupones |
