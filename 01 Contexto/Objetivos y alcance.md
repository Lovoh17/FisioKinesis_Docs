---
tags: [contexto, alcance]
---

# Objetivos y alcance

Volver a [[00 Inicio]]

## Objetivo general
Desarrollar una aplicación multiplataforma (Flutter) con base de datos SQLite (gestionada por Laravel) que gestione pacientes, fisioterapeutas, disponibilidad, citas y planes de tratamiento de la clínica Fisiokinesis, para reducir los choques de horario y las inasistencias y mejorar el seguimiento de la atención.

## Objetivos específicos
1. **Agenda sin choques:** asignar citas validando automáticamente la disponibilidad de fisioterapeuta (horario, descansos, ausencias), consultorio y tiempos de traslado (domicilio/hospital).
2. **Autoservicio del paciente:** permitir reservar en línea eligiendo a cualquier fisioterapeuta o uno específico (con recargo), con pago en línea **simulado** opcional.
3. **Menos inasistencias:** enviar recordatorios automáticos y registrar confirmaciones y cancelaciones.
4. **Seguimiento clínico-administrativo:** llevar el control de planes de tratamiento por sesiones, notas de evolución y pagos.
5. **Indicadores:** ofrecer un dashboard y reportes de ocupación, asistencia, productividad e ingresos.

## Alcance (dentro)
| Módulo | Incluye |
|---|---|
| Autenticación y usuarios | Login, roles, recuperación de contraseña |
| Pacientes | Registro, datos de contacto, antecedentes, historial |
| Personal | Fisioterapeutas, especialidades, horarios laborales, ausencias |
| Agenda / Citas | Crear, reprogramar, cancelar, confirmar, check-in, no-show |
| Modalidades | Clínica, domicilio (dirección + traslado), hospital |
| Planes de tratamiento | Diagnóstico, nº de sesiones prescritas, progreso |
| Evolución | Nota por sesión (dolor EVA, técnicas aplicadas, observaciones) |
| Pagos | Registro de pago por sesión o paquete, saldo del paciente |
| Notificaciones | Recordatorios (correo/push; WhatsApp en fase 2) |
| Reportes | Ocupación, inasistencia, citas por servicio, ingresos |
| Portal del paciente | Registro, reservar cita (cualquier fisio o uno específico con recargo), mis citas, cancelar/reprogramar, ejercicios |
| Pago en línea simulado | Opcional para el paciente; retención de horario, tarjetas de prueba, comprobante, reembolso simulado |
| Dashboard y calendario | KPIs por rol; calendario día/semana por horas con huecos libres, descansos y arrastrar para reprogramar |
| Horarios y descansos | Bloques por día, descansos, vigencias, ausencias, feriados |

## Fuera de alcance (v1)
- Facturación electrónica (FEL de SAT Guatemala) → posible integración futura
- Pasarela de pago **real** (solo se simula; queda una interfaz lista para integrarla)
- Historia clínica médica completa (recetas, imágenes DICOM)
- Integración con aseguradoras
- Inventario de insumos
- Telemedicina / videollamadas

Detalle de fases en [[Roadmap]].
