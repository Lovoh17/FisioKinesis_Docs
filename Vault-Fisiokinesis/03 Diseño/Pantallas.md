---
tags: [diseño, ui, pantallas]
---

# Pantallas

Volver a [[00 Inicio]] · Flutter: [[Estructura del proyecto Flutter]]

## Inventario
| # | Pantalla | Roles | Plataforma | RF | Fase |
|---|---|---|---|---|---|
| P01 | Login / recuperar contraseña | Todos | Todas | RF-01, RF-03 | MVP |
| P02 | Agenda (día / semana, filtros) | Recepción, Admin | Web | RF-16 | MVP |
| P03 | Nueva cita / reprogramar (wizard) | Recepción | Web | RF-13–15, RF-17 | MVP |
| P04 | Detalle de cita (acciones de estado) | Recepción, Fisio | Todas | RF-18, RF-19 | MVP |
| P05 | Lista y búsqueda de pacientes | Recepción, Fisio | Todas | RF-05 | MVP |
| P06 | Ficha del paciente (pestañas: datos · antecedentes · planes · citas · pagos · archivos) | Según rol | Todas | RF-04, 06, 07, 08 | MVP |
| P07 | Mi agenda de hoy | Fisio | Móvil/tablet | RF-16 | MVP |
| P08 | Atención / nota de evolución | Fisio | Móvil/tablet | RF-23 | MVP |
| P09 | Plan de tratamiento (progreso + gráfica de EVA) | Fisio | Todas | RF-22, 24, 25 | MVP |
| P10 | Registrar pago / paquetes / saldo | Recepción | Web | RF-26–28 | MVP |
| P11 | Fisioterapeutas: horarios y ausencias | Admin, Recepción | Web | RF-09–11 | MVP |
| P12 | Catálogos y configuración | Admin | Web | RF-12 | MVP |
| P13 | Usuarios | Admin | Web | RF-02 | MVP |
| P14 | Reportes (exportar) | Admin | Web | RF-32–35 | v1.0 |
| P17 | **Dashboard** por rol | Admin, Recepción, Fisio | Web/tablet | RF-51 | MVP |
| P18 | **Editor de horarios y descansos** | Admin, Recepción | Web | RF-10, RF-53 | MVP |
| P15 | Confirmar/cancelar desde enlace (web pública) | Paciente | Web | RF-31 | v1.0 |
| P16 | Portal: registro e inicio | Paciente | Móvil/web | RF-37, RF-61 | MVP |
| P19 | Portal: reservar (servicio → fisio o cualquiera → horario → resumen) | Paciente | Móvil/web | RF-39–44 | MVP |
| P20 | Portal: checkout simulado | Paciente | Móvil/web | RF-45–47 | MVP |
| P21 | Portal: mis citas, pagos y ejercicios | Paciente | Móvil/web | RF-38, RF-43, RF-59 | MVP |

## Navegación
```mermaid
flowchart LR
    L[P01 Login] --> RB{Rol}
    RB -- Recepción/Admin --> AG[P02 Agenda]
    RB -- Fisio --> MA[P07 Mi agenda]
    AG --> NC[P03 Nueva cita]
    AG --> DC[P04 Detalle cita]
    AG --> PA[P05 Pacientes] --> FP[P06 Ficha]
    DC --> PG[P10 Pago]
    MA --> DC
    DC --> AT[P08 Atención] --> PL[P09 Plan]
    AG --> CF[P11-P13 Configuración]
    AG --> RP[P14 Reportes]
    RB -- Paciente --> PH[P21 Mis citas] --> PR[P19 Reservar] --> PC[P20 Checkout]
    RB -- Admin/Recepción/Fisio --> DB[P17 Dashboard] --> AG
```

## Bocetos (wireframes)

### P02 · Agenda (web, recepción)
```
┌────────────────────────────────────────────────────────────────────────────┐
│ ☰ FisioAgenda      Agenda   Pacientes   Pagos   Reportes        👤 Recepción │
├────────────────────────────────────────────────────────────────────────────┤
│ ◀ Hoy ▶  Martes 1 dic 2026   [Día|Semana]  Fisio: [Todos ▾] Cons: [Todos ▾] │
│                                                         [ + Nueva cita ]    │
├──────┬──────────────────┬──────────────────┬──────────────────┬────────────┤
│      │ Lic. Ana P.      │ Lic. Carlos M.   │ Lic. Sofía R.    │            │
├──────┼──────────────────┼──────────────────┼──────────────────┤ Leyenda    │
│ 7:00 │ ■ J. López  303  │                  │ ▲ Domicilio      │ ■ Program. │
│ 8:00 │ ■ M. Ruiz   303  │ ✔ P. Gómez  315  │ ▲ Z.10 (traslado)│ ✔ Confirm. │
│ 9:00 │ ● EN CURSO       │ ✔ R. Díaz   315  │ ░ traslado       │ ● En curso │
│10:00 │                  │ ✖ cancelada      │ ■ L. Mejía  303  │ ✖ Cancel.  │
│11:00 │ ⚠ A. Castro 303  │                  │                  │ ⚠ Alerta   │
└──────┴──────────────────┴──────────────────┴──────────────────┴────────────┘
```

### P03 · Nueva cita (wizard de 4 pasos)
```
┌──────────────────────────── Nueva cita ────────────────────────────┐
│ ① Paciente ─── ② Servicio ─── ③ Horario ─── ④ Confirmar            │
├────────────────────────────────────────────────────────────────────┤
│ Paciente:  [ María Ruiz · 5512-3344        🔍 ]  [+ Nuevo]          │
│ Servicio:  [ Sesión de fisioterapia (60 min) ▾ ]                    │
│ Modalidad: (•) Clínica  ( ) Domicilio  ( ) Hospital                 │
│ Fisio:     [ Cualquiera ▾ ]     Plan: [ Lumbalgia · 4/10 ▾ ]        │
│                                                                     │
│ Horarios libres          Mar 1        Mié 2        Jue 3            │
│                        [ 8:00 ]     [ 7:00 ]     [ 9:00 ]           │
│                        [10:00 ]     [ 9:00 ]     [14:00 ]           │
│                        [15:00 ]     [16:00 ]     [17:00 ]           │
│ ☐ Repetir:  [L][M][X][J][V]  por [10] sesiones                      │
│                                     [ Cancelar ]  [ Siguiente → ]   │
└────────────────────────────────────────────────────────────────────┘
```

### P08 · Atención / nota de evolución (tablet, fisio)
```
┌──────────────────────── Atención en curso ⏱ 00:23 ────────────────────┐
│ María Ruiz · 42 años · Plan: Lumbalgia mecánica · Sesión 5 de 10      │
│ ⚠ Alergias: ninguna    Última EVA: 6 → 4                              │
├───────────────────────────────────────────────────────────────────────┤
│ EVA inicial  0 ─────────●───── 10   (6)                                │
│ Técnicas:  [✔ Ultrasonido] [✔ TENS] [ K-Taping ] [✔ Masaje] [+ más]    │
│ Observaciones:                                                         │
│ ┌───────────────────────────────────────────────────────────────────┐ │
│ │ Mejora en flexión lumbar, refiere menos dolor al sentarse...      │ │
│ └───────────────────────────────────────────────────────────────────┘ │
│ Indicaciones para casa: [ Ejercicios de Williams 2x/día ]              │
│ EVA final    0 ──────●──────── 10   (4)                                │
│                                        [ Guardar borrador ] [Finalizar]│
└───────────────────────────────────────────────────────────────────────┘
```

> [!tip] Diseño visual
> Usar Material 3 con un color semilla verde/azul clínico. La agenda debe distinguir el estado **por color y por ícono** (no solo color) por accesibilidad.

### P17 · Dashboard (admin)
```
┌──────────────────────────────── Dashboard · martes 1 dic ────────────────────────────────┐
│ ┌─ Citas hoy ─┐ ┌─ Ocupación ─┐ ┌─ Ingresos hoy ─┐ ┌─ No-show 30 d ─┐ ┌─ Por cobrar ─┐ │
│ │   42  ▲8%   │ │   78 %      │ │   Q 6,450      │ │    7.5 %  ▼    │ │  Q 1,200     │ │
│ └─────────────┘ └─────────────┘ └────────────────┘ └────────────────┘ └──────────────┘ │
│ ┌─ Próximas citas ──────────────────────┐ ┌─ Alertas ─────────────────────────────────┐ │
│ │ 10:00 M. Ruiz · Lic. Ana · 303 [✔ In] │ │ ⚠ 2 pagos en línea rechazados             │ │
│ │ 10:15 J. López · Lic. Carlos · 315    │ │ ⚠ Ausencia por aprobar: Lic. Sofía (vie)  │ │
│ │ 10:30 Domicilio · Z.10 · Lic. Sofía   │ │ ⚠ P. Gómez: 3 no-shows en 90 días         │ │
│ └───────────────────────────────────────┘ └───────────────────────────────────────────┘ │
│ ┌─ Citas por día (4 semanas) ─────────────────┐ ┌─ Reservas por canal ─┐               │
│ │ ▁▃▅▇▆▅▂ ▂▄▆▇▇▆▃ ▃▅▆▇▇▅▂ ▃▆▇█▇▆▃               │ │ Portal 34% · Rec 66% │               │
│ └─────────────────────────────────────────────┘ └──────────────────────┘               │
└──────────────────────────────────────────────────────────────────────────────────────────┘
```

### P19 · Portal: elegir fisioterapeuta (móvil)
```
┌──────────────────────────────┐
│ ←  Reservar · paso 2 de 4    │
│ Sesión de fisioterapia · 60' │
│ En clínica · Q250            │
├──────────────────────────────┤
│ ( ) Cualquier fisioterapeuta │
│     Primer horario libre     │
│     Sin recargo              │
├──────────────────────────────┤
│ (•) 👩 Lic. Ana Pérez        │
│     Deportiva · Neurológica  │
│     ★ 4.9 · + Q50 elección   │
├──────────────────────────────┤
│ ( ) 👨 Lic. Carlos Méndez    │
│     Traumatológica           │
│     ★ 4.7 · + Q35 elección   │
├──────────────────────────────┤
│        [ Ver horarios → ]    │
└──────────────────────────────┘
```

### P20 · Portal: checkout simulado (móvil)
```
┌──────────────────────────────┐
│ ←  Pago          ⏱ 09:41     │
│ ⓘ MODO DEMOSTRACIÓN          │
│   No se realizan cobros      │
├──────────────────────────────┤
│ Sesión de fisioterapia  Q250 │
│ Elección Lic. Ana        Q50 │
│ ──────────────────────────── │
│ Total                   Q300 │
├──────────────────────────────┤
│ Número  [4242 4242 4242 4242]│
│ Vence   [12/28]  CVV [123]   │
│ Titular [MARIA RUIZ        ] │
│                              │
│      [   Pagar Q300   ]      │
│   Prefiero pagar en clínica  │
└──────────────────────────────┘
```
