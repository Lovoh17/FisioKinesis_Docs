---
tags: [gestion, riesgos]
---

# Riesgos

Volver a [[00 Inicio]]

**Escala:** Probabilidad (P) e Impacto (I) de 1 (bajo) a 3 (alto). **Exposición = P × I** → 1–2 🟢 · 3–4 🟡 · 6–9 🔴

| ID | Riesgo | P | I | Exp. | Prevención | Contingencia |
|---|---|---|---|---|---|---|
| R01 | La clínica no responde o no participa en la validación de requerimientos | 2 | 3 | 🔴 6 | Contactar temprano por WhatsApp y correo; preparar una entrevista corta (≤ 20 min) | Validar con otra clínica de fisioterapia accesible y documentar el supuesto |
| R02 | Doble reserva por concurrencia | 2 | 3 | 🔴 6 | Transacción con `FOR UPDATE` + pruebas de concurrencia | Alerta y reasignación manual; reporte de conflictos |
| R03 | Retraso por curva de aprendizaje (Flutter, backend) | 3 | 2 | 🔴 6 | Sprint 0 de preparación; tutoriales; programar en pares | Recortar alcance a solo las prioridades **M** |
| R04 | Fuga de datos clínicos | 1 | 3 | 🟡 3 | HTTPS, RBAC en el backend, hash de contraseñas, auditoría | Revocar tokens, rotar credenciales, notificar a la clínica |
| R05 | Cambios de alcance durante el desarrollo | 2 | 2 | 🟡 4 | Alcance firmado ([[Objetivos y alcance]]); backlog priorizado | Mover lo nuevo a v1.1/v2 |
| R06 | Errores de zona horaria (citas desfasadas 6 h) | 2 | 2 | 🟡 4 | UTC en la BD (ADR-005) y pruebas unitarias de conversión | Script de corrección de datos |
| R07 | Recordatorios que no llegan (spam, SMTP caído) | 2 | 2 | 🟡 4 | Proveedor de correo confiable; SPF/DKIM | Reintentos; lista de fallidos para que recepción llame |
| R08 | Pérdida de datos por falla del servidor | 1 | 3 | 🟡 3 | Respaldo diario fuera del servidor (RNF-09) | Restaurar el último respaldo; procedimiento documentado |
| R09 | Baja adopción del personal (prefieren la agenda en papel) | 2 | 3 | 🔴 6 | Involucrar a recepción en el diseño; UI simple (RNF-11); capacitación | Periodo de transición con doble registro |
| R10 | Integrante del equipo se retira o no aporta | 2 | 2 | 🟡 4 | Tareas pequeñas y visibles; bitácora; revisión semanal | Redistribuir tareas; documentación al día |
| R11 | Pacientes acaparan horarios desde el portal (reservas que no usan) | 2 | 2 | 🟡 4 | Máximo 3 citas activas (RN-17), retención de 10 min, alerta por no-shows | Bloquear la reserva en línea a pacientes con 3+ no-shows |
| R12 | Alguien confunde el pago simulado con uno real o ingresa una tarjeta real | 2 | 2 | 🟡 4 | Aviso visible de "modo demostración"; nunca se guarda el número completo ni el CVV | Purgar datos; reforzar el mensaje en la UI |
| R13 | El calendario con arrastrar es complejo de construir en Flutter | 2 | 2 | 🟡 4 | Prototipo temprano en S3; evaluar `syncfusion_flutter_calendar` vs. uno propio | Versión sin arrastrar (botón "Reprogramar") |

## Matriz
|  | **I = 1** | **I = 2** | **I = 3** |
|---|---|---|---|
| **P = 3** | | R03 | |
| **P = 2** | | R05, R06, R07, R10, R11, R12, R13 | R01, R02, R09 |
| **P = 1** | | | R04, R08 |
