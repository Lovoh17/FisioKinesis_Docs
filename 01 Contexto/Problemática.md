---
tags: [contexto]
estado: hipótesis
---

# Problemática

Volver a [[00 Inicio]] · Fuente: [[Clínica Fisiokinesis]]

## Situación actual (hipótesis)
Fisiokinesis atiende **~48 visitas diarias** en **2 consultorios** (303 y 315), además de pacientes **a domicilio** y **hospitalizados**. Su sitio web solo ofrece **teléfono (2508-7000) y WhatsApp** como canales de contacto; no hay agenda en línea, portal del paciente ni recordatorios automáticos.

Se asume que la agenda se lleva de forma manual o semimanual (cuaderno, Excel o calendario compartido) y que la coordinación se hace por WhatsApp.

## Problemas detectados

| # | Problema | Causa probable | Consecuencia | Afectados |
|---|---|---|---|---|
| P1 | Choques de horario | Agenda manual sin validación de disponibilidad | Pacientes esperando, sobrecarga de fisioterapeutas | Recepción, fisioterapeutas, pacientes |
| P2 | Inasistencias (*no-shows*) | No hay recordatorios automáticos | Huecos en la agenda, pérdida de ingresos | Clínica, fisioterapeutas |
| P3 | Descontrol de sesiones del plan | Los tratamientos son de 10–20 sesiones y se llevan a mano | Pacientes que abandonan sin seguimiento, cobros mal llevados | Pacientes, administración |
| P4 | Coordinación de visitas a domicilio/hospital | Traslados no se reservan en la agenda | Retrasos, citas en clínica afectadas | Fisioterapeutas, pacientes a domicilio |
| P5 | Expediente y evolución dispersos | Notas en papel o en distintos lugares | Difícil ver el progreso del paciente o pasarlo a otro fisioterapeuta | Fisioterapeutas, pacientes |
| P6 | Saturación del WhatsApp/teléfono | Todo agendamiento pasa por recepción | Tiempo de recepción consumido, mensajes sin responder | Recepción, pacientes |
| P7 | Sin datos para decidir | No hay reportes | No se sabe ocupación, tasa de inasistencia ni servicios más demandados | Administración |

## Árbol de problema (resumen)
```mermaid
flowchart TB
    PC["Problema central:<br/>Gestión manual e ineficiente<br/>de citas y atención"]
    C1[Agenda en papel / Excel] --> PC
    C2[Canal único: teléfono y WhatsApp] --> PC
    C3[Sin recordatorios] --> PC
    C4[Sin expediente digital] --> PC
    PC --> E1[Choques de horario]
    PC --> E2[Inasistencias]
    PC --> E3[Abandono de tratamientos]
    PC --> E4[Recepción saturada]
    PC --> E5[Sin indicadores]
```

> [!todo] Validar
> Confirmar cada fila con la entrevista a recepción/administración. Ver [[Preguntas abiertas]].
