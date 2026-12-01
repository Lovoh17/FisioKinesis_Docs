---
tags: [requerimientos, modulos, alcance]
version: 0.2
---

# Módulos del sistema

Volver a [[00 Inicio]] · Plan: [[Plan de trabajo]] · RF: [[Requerimientos funcionales]]

FisioAgenda tiene **dos caras** sobre un mismo backend:

```mermaid
flowchart LR
    subgraph Clinica["🏥 App de la clínica (Flutter Web + tablet)"]
        M03[M03 Dashboard]
        M04[M04 Calendario y agenda]
        M05[M05 Horarios y descansos]
        M06[M06 Pacientes / expediente]
        M07[M07 Atención clínica]
        M08[M08 Caja y pagos]
        M11[M11 Reportes]
        M02[M02 Usuarios y roles]
        M12[M12 Configuración]
    end
    subgraph Portal["📱 Portal del paciente (Flutter móvil + web)"]
        M09[M09 Reserva en línea]
        M10[M10 Pago en línea simulado]
        P2[Mis citas · ejercicios · encuestas]
    end
    API[(API Laravel<br/>M01 Auth · M13 Notificaciones · M14 Auditoría)]
    Clinica --> API
    Portal --> API
```

## Catálogo de módulos
Prioridad: **M** = MVP obligatorio · **S** = debería · **C** = extra si da el tiempo

| ID | Módulo | Lado | Prio | Qué incluye |
|---|---|---|---|---|
| **M01** | Autenticación y cuentas | Ambos | M | Login, registro de pacientes con verificación de correo, recuperar contraseña, tokens Sanctum (access + refresh), bloqueo por intentos |
| **M02** | Usuarios y roles | Clínica | M | Admin crea usuarios de **recepción** y **fisioterapeutas** (cada doctor con su cuenta); un usuario puede tener varios roles; activar o desactivar |
| **M03** | Dashboard | Clínica | M | KPIs del día y del mes, próximas citas, alertas (ver detalle abajo); vista distinta por rol |
| **M04** | Calendario y agenda | Clínica | M | Vista **día / semana** por horas (franjas de 15 min), columnas por fisio o consultorio, horarios libres resaltados, descansos y ausencias sombreados, crear cita con clic, **arrastrar para reprogramar**, colores por estado |
| **M05** | Horarios, descansos y ausencias | Clínica | M | Editor semanal por fisio (varios bloques por día), descansos (almuerzo), vigencia desde/hasta, copiar horario a otros días, ausencias (vacaciones, incapacidad), bloqueos de consultorio, feriados |
| **M06** | Pacientes y expediente | Clínica | M | Registro, búsqueda, contactos, direcciones, condiciones (alergias, cirugías…), contactos de emergencia, archivos, historial |
| **M07** | Atención clínica | Clínica | M | Check-in, iniciar y finalizar, nota de evolución (EVA, técnicas), planes de tratamiento con progreso, adendums, **programa de ejercicios para casa** (S) |
| **M08** | Caja, órdenes y pagos | Clínica | M | Órdenes por cita, recargos, cobros en efectivo / POS / transferencia, paquetes, saldo del paciente, comprobante PDF interno, anulaciones |
| **M09** | Portal: reserva en línea | Paciente | M | Elegir servicio → modalidad → **"cualquier fisio"** (sin recargo) **o un fisio específico (con recargo)** → fecha → horario libre → confirmar; mis citas; cancelar o reprogramar según la política |
| **M10** | Pago en línea **simulado** | Paciente | M (opcional para el usuario) | Al reservar, el paciente elige **"Pagar ahora"** (tarjeta simulada) **o "Pagar en la clínica"**. Retiene el horario 10 min, simula la pasarela con tarjetas de prueba y emite el comprobante |
| **M11** | Reportes | Clínica | S | Ocupación, inasistencias, ingresos por servicio / fisio / método, recargos cobrados, satisfacción; exportar a Excel y PDF |
| **M12** | Configuración y catálogos | Clínica | M | Servicios, precios por modalidad con vigencia, tarifas de elección por fisio, consultorios, técnicas, métodos de pago, parámetros de reglas |
| **M13** | Notificaciones | Backend | M/S | Correo de confirmación y recordatorios 24 h / 2 h (M); push (S); enlace confirmar/cancelar (S); WhatsApp (C) |
| **M14** | Auditoría y seguridad | Backend | M | Bitácora de cambios y de lecturas del expediente, RBAC con Policies |
| **M15** | Extras de valor | Ambos | S/C | Ver la tabla de mejoras propuestas |

## Detalle de los módulos clave

### M03 · Dashboard
| Widget | Admin | Recepción | Fisio |
|---|---|---|---|
| Citas de hoy por estado (programadas, confirmadas, en curso, completadas, no-show) | ✅ | ✅ | solo las suyas |
| Próximas 5 citas con botón de check-in | ✅ | ✅ | ✅ |
| **Ocupación %** del día y de la semana (horas reservadas ÷ horas laborales sin descansos) | ✅ | ✅ | la suya |
| Ingresos del día y del mes, saldo pendiente por cobrar | ✅ | del día | — |
| Tasa de inasistencia de los últimos 30 días | ✅ | ✅ | la suya |
| Reservas por canal (portal vs. recepción) y % pagado en línea | ✅ | — | — |
| Planes en riesgo de abandono | ✅ | — | ✅ |
| Alertas: pagos en línea rechazados, ausencias por aprobar, pacientes con 3+ no-shows | ✅ | ✅ | — |
| Gráfica de citas por día (últimas 4 semanas) y servicios más pedidos | ✅ | — | — |

### M04 · Calendario
- **Eje vertical:** horas de 6:00 a 20:00 en franjas de 15 min. **Columnas:** un fisio por columna (o consultorio).
- **Capas visuales:** fuera de horario (gris) · descanso (rayado) · ausencia o feriado (bloque rojo tenue) · libre (blanco, clic para agendar) · cita (color del estado + ícono).
- **Acciones:** clic en un hueco → nueva cita precargada · arrastrar → reprogramar (valida en el backend; si choca, regresa a su lugar y muestra el motivo) · clic en una cita → detalle con acciones de estado.
- **Filtros:** fisio, consultorio, modalidad, estado. **Navegación:** hoy / anterior / siguiente / ir a fecha.
- **Vista "Mi agenda"** para el fisio en el móvil: lista del día con cronómetro de la sesión.

### M05 · Horarios y descansos
```
Lic. Ana Pérez · vigente desde 01/12/2026
┌──────┬─────────────────────────────┬──────────────────────┐
│ Día  │ Bloques de trabajo          │ Descansos            │
├──────┼─────────────────────────────┼──────────────────────┤
│ Lun  │ 07:00–12:00 · 13:00–17:00   │ 10:00–10:15 pausa    │
│ Mar  │ 07:00–17:00                 │ 12:00–13:00 almuerzo │
│ Mié  │ 07:00–17:00                 │ 12:00–13:00 almuerzo │
│ Jue  │ —  (libre)                  │                      │
│ Vie  │ 07:00–17:00                 │ 12:00–13:00 almuerzo │
│ Sáb  │ 08:00–12:00                 │                      │
└──────┴─────────────────────────────┴──────────────────────┘
[Copiar lunes a…]  [+ Ausencia]  [Guardar nueva vigencia]
```
Validaciones: los descansos caen dentro de su bloque; los bloques no se traslapan entre sí; el horario queda dentro del horario de la clínica. Cambiar un horario con citas futuras afectadas muestra la lista de esas citas para reprogramarlas.

### M09 + M10 · Reserva y pago (portal)
```mermaid
flowchart TD
    A[Paciente inicia sesión] --> B[Elige servicio y modalidad]
    B --> C{¿Elegir fisioterapeuta?}
    C -- Cualquiera --> D[Horarios libres de todos<br/>sin recargo]
    C -- Específico --> E[Ve perfil, especialidades<br/>y recargo Q de ese fisio]
    E --> F[Horarios libres de ese fisio]
    D --> G[Elige fecha y hora]
    F --> G
    G --> H[Resumen: servicio + recargo + total]
    H --> I{¿Cómo paga?}
    I -- En la clínica --> J[Cita PROGRAMADA<br/>orden ABIERTA con saldo]
    I -- Pagar ahora --> K[Cita PENDIENTE_PAGO<br/>retiene el horario 10 min]
    K --> L[Formulario de tarjeta simulada]
    L --> M{Simulador}
    M -- Aprobada --> N[Pago APROBADO<br/>cita PROGRAMADA<br/>comprobante]
    M -- Rechazada --> O[Mensaje y reintentar<br/>o pagar en clínica]
    O --> L
    O --> J
    K -. expira sin pagar .-> P[Cita EXPIRADA<br/>horario liberado]
```

**Simulador de pasarela (M10):** valida el formato (algoritmo de Luhn, fecha futura, CVV de 3–4 dígitos) y responde según el número:

| Tarjeta de prueba | Resultado | Código |
|---|---|---|
| `4242 4242 4242 4242` | Aprobada | `00` |
| `5555 5555 5555 4444` | Aprobada (Mastercard) | `00` |
| `4000 0000 0000 0002` | Rechazada genérica | `05` |
| `4000 0000 0000 9995` | Fondos insuficientes | `51` |
| `4000 0000 0000 0069` | Tarjeta vencida | `54` |
| Cualquier otra válida | Aprobada | `00` |

> [!warning] Es una simulación
> En pantalla se indica claramente "**Modo demostración: no se realizan cobros reales**". El backend nunca guarda el número completo ni el CVV, solo la marca y los últimos 4 dígitos. Si en el futuro se integra una pasarela real (por ejemplo, un procesador local de Guatemala), solo se cambia la implementación de `PasarelaPagoInterface`.

## Mejoras propuestas (M15)
| # | Mejora | Valor para la clínica | Prio |
|---|---|---|---|
| X1 | **Asignación automática balanceada** cuando el paciente elige "cualquiera" (al fisio con menos carga ese día) | Reparte el trabajo de forma justa | M |
| X2 | **Código de reserva + QR** para hacer check-in rápido en recepción | Menos tiempo en recepción | S |
| X3 | **Lista de espera** con aviso automático cuando se libera un horario | Rellena huecos por cancelaciones | S |
| X4 | **Programa de ejercicios en casa** (videos o imágenes) visible en el portal | Mejora la adherencia al tratamiento | S |
| X5 | **Encuesta de satisfacción** post-cita (estrellas + NPS) | Mide la calidad del servicio | S |
| X6 | **Consentimiento informado y aviso de privacidad** digitales al registrarse | Respaldo legal, datos de salud | M |
| X7 | **Feriados precargados** de Guatemala y cierre automático de la agenda | Evita reservas en días cerrados | M |
| X8 | **Recordatorio por WhatsApp** (enlace `wa.me` prellenado desde recepción; API oficial en el futuro) | El canal más usado en Guatemala | C |
| X9 | **Paquetes de sesiones** comprables en el portal | Flujo de caja anticipado | S |
| X10 | **Política de cancelación visible** + cancelación tardía registrada | Reduce las inasistencias | M |
| X11 | **Modo oscuro** y accesibilidad (texto grande, contraste) | Pacientes de la tercera edad | C |
| X12 | **Cupones o descuentos** (línea `DESCUENTO` en la orden) | Promociones | C |
| X13 | **Preparado para multisede** (agregar `sedes` sin rediseñar) | Crecimiento | C |
