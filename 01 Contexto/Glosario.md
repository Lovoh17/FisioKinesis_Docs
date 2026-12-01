---
tags: [contexto, glosario]
---

# Glosario

Volver a [[00 Inicio]]

| Término | Definición |
|---|---|
| **Cita** | Reserva de un bloque de tiempo para atender a un paciente con un fisioterapeuta, en una modalidad y (si aplica) un consultorio. |
| **Sesión** | Atención efectivamente realizada. Una cita *completada* genera una sesión con su nota de evolución. |
| **Plan de tratamiento** | Conjunto de sesiones prescritas para un diagnóstico (ej. 10 sesiones por lumbalgia). |
| **Modalidad** | Dónde se atiende: `CLINICA`, `DOMICILIO` u `HOSPITAL`. |
| **Consultorio** | Espacio físico de la clínica (303, 315). Solo aplica a la modalidad clínica. |
| **Servicio** | Tipo de atención con duración y precio base (ej. "Fisioterapia general 60 min", "Punción seca"). |
| **Disponibilidad / horario laboral** | Bloques semanales en que un fisioterapeuta puede atender. |
| **Ausencia / bloqueo** | Periodo en que un fisioterapeuta o consultorio no está disponible (vacaciones, capacitación, mantenimiento). |
| **Buffer de traslado** | Tiempo reservado antes/después de una cita a domicilio u hospital para el desplazamiento. |
| **No-show / inasistencia** | El paciente no llegó y no canceló a tiempo. |
| **Check-in** | Marca de que el paciente llegó a su cita. |
| **EVA** | Escala Visual Analógica del dolor, de 0 (sin dolor) a 10 (dolor máximo). |
| **Nota de evolución** | Registro clínico breve por sesión: EVA, técnicas aplicadas, observaciones, indicaciones. |
| **Paquete** | Compra anticipada de N sesiones con precio especial. |
| **Recordatorio** | Notificación automática previa a la cita. |
| **ADR** | *Architecture Decision Record*: registro de una decisión técnica. Ver [[Decisiones (ADR)]]. |
| **MVP** | Producto mínimo viable. Ver [[Roadmap]]. |
| **Portal del paciente** | Parte de la app donde el paciente se registra, reserva, paga (simulado) y ve sus citas. Ver [[Módulos del sistema]]. |
| **Recargo por elección** | Monto extra que se cobra cuando el paciente elige a un fisioterapeuta específico (RN-16). Elegir "cualquiera" no tiene recargo. |
| **Retención** | Bloqueo temporal (10 min) de un horario mientras el paciente paga en línea; estado `PENDIENTE_PAGO` (RN-15). |
| **Orden** | Lo que el paciente debe: encabezado + líneas (sesión, recargo, paquete, descuento). Su saldo se calcula en `v_orden_saldo`. |
| **Pago simulado** | Pago en línea de demostración con tarjetas de prueba; no mueve dinero real (RN-18). |
| **Descanso** | Pausa dentro de un bloque laboral (ej. almuerzo) en la que no se agenda (RN-19). |
| **Supertipo `personas`** | Tabla única con los datos personales que comparten pacientes, fisioterapeutas y usuarios. |
