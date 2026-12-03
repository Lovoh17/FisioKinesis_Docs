---
tags: [requerimientos, rf]
version: 0.2
---

# Requerimientos funcionales

Volver a [[00 Inicio]] · Roles: [[Actores y roles]] · Reglas: [[Reglas de negocio]]

**Prioridad (MoSCoW):** **M** = Must (MVP) · **S** = Should · **C** = Could · **W** = Won't (por ahora)

## Autenticación y usuarios
| ID | Requerimiento | Prioridad | Rol |
|---|---|---|---|
| RF-01 | El sistema debe permitir iniciar sesión con correo y contraseña, y cerrarla. | M | Todos |
| RF-02 | El administrador debe poder crear, editar, desactivar y asignar rol a usuarios. | M | Admin |
| RF-03 | El usuario debe poder recuperar su contraseña con un enlace enviado a su correo. | S | Todos |

## Pacientes
| ID | Requerimiento | Prioridad | Rol |
|---|---|---|---|
| RF-04 | Registrar paciente con nombres, apellidos, DPI/pasaporte (opcional), fecha de nacimiento, sexo, teléfono, correo, dirección y contacto de emergencia. | M | Recepción |
| RF-05 | Buscar pacientes por nombre, teléfono o documento, con resultados en menos de 1 s. | M | Recepción, Fisio |
| RF-06 | Registrar antecedentes clínicos del paciente (diagnóstico de referencia, médico referente, alergias, cirugías, observaciones). | M | Fisio |
| RF-07 | Ver el historial del paciente: citas, planes, sesiones, notas y pagos. | M | Fisio, Recepción (sin datos clínicos) |
| RF-08 | Adjuntar archivos al expediente (PDF/imagen: referencias médicas, radiografías), hasta 10 MB cada uno. | C | Fisio |

## Personal y disponibilidad
| ID | Requerimiento | Prioridad | Rol |
|---|---|---|---|
| RF-09 | Registrar fisioterapeutas con sus especialidades y si atienden a domicilio/hospital. | M | Admin |
| RF-10 | Definir el horario laboral semanal de cada fisioterapeuta (día, hora de inicio y fin). | M | Admin, Recepción |
| RF-11 | Registrar ausencias o bloqueos de fisioterapeutas y consultorios (fecha/hora de inicio y fin, motivo). | M | Admin, Recepción |
| RF-12 | Administrar catálogos: servicios (duración, precio), consultorios y especialidades. | M | Admin |

## Agenda y citas
| ID | Requerimiento | Prioridad | Rol |
|---|---|---|---|
| RF-13 | Crear una cita indicando paciente, servicio, fisioterapeuta, modalidad, fecha y hora; si la modalidad es clínica, el consultorio, y si es domicilio/hospital, la dirección o el centro. | M | Recepción |
| RF-14 | Validar al crear o mover una cita que no haya choque con el fisioterapeuta, el consultorio ni el paciente, y que esté dentro del horario laboral (ver [[Reglas de negocio#RN-01 Sin traslapes]]). | M | Sistema |
| RF-15 | Sugerir los próximos horarios libres según servicio, fisioterapeuta y modalidad. | S | Recepción |
| RF-16 | Mostrar la agenda en vista de día y semana, filtrable por fisioterapeuta y consultorio, con colores por estado. | M | Recepción, Fisio |
| RF-17 | Reprogramar una cita conservando su historial de cambios. | M | Recepción |
| RF-18 | Cancelar una cita registrando motivo y quién canceló (paciente/clínica). | M | Recepción |
| RF-19 | Registrar check-in, inicio y fin de la atención, y marcar no-show. | M | Recepción, Fisio |
| RF-20 | Agendar citas recurrentes para un plan (ej. lunes, miércoles y viernes a las 10:00 durante 10 sesiones), validando cada ocurrencia. | S | Recepción |
| RF-21 | Gestionar una lista de espera por fisioterapeuta o franja y avisar cuando se libere un espacio (desde recepción o el portal). | S | Recepción, Paciente |

## Atención y tratamiento
| ID | Requerimiento | Prioridad | Rol |
|---|---|---|---|
| RF-22 | Crear un plan de tratamiento con diagnóstico, objetivo, nº de sesiones prescritas y fisioterapeuta responsable. | M | Fisio |
| RF-23 | Registrar la nota de evolución de cada sesión: EVA inicial/final, técnicas aplicadas, observaciones e indicaciones para casa. | M | Fisio |
| RF-24 | Mostrar el progreso del plan (sesiones realizadas/prescritas) y una gráfica de la evolución de la EVA. | S | Fisio |
| RF-25 | Cerrar un plan como completado, abandonado o derivado. | M | Fisio |

## Pagos
| ID | Requerimiento | Prioridad | Rol |
|---|---|---|---|
| RF-26 | Registrar pagos por sesión o por paquete (monto, método, fecha, referencia). | M | Recepción |
| RF-27 | Mostrar el saldo del paciente (sesiones pagadas vs. realizadas) y las sesiones de paquete disponibles. | S | Recepción |
| RF-28 | Emitir un comprobante interno de pago en PDF (no fiscal). | C | Recepción |

## Notificaciones
| ID | Requerimiento | Prioridad | Rol |
|---|---|---|---|
| RF-29 | Enviar recordatorios automáticos de cita 24 h y 2 h antes (correo o notificación push; WhatsApp en fase 2). | M | Sistema |
| RF-30 | Notificar al fisioterapeuta cuando se le asigna, mueve o cancela una cita. | S | Sistema |
| RF-31 | Permitir que el paciente confirme o cancele la cita desde el enlace del recordatorio. | S | Paciente |

## Reportes y auditoría
| ID | Requerimiento | Prioridad | Rol |
|---|---|---|---|
| RF-32 | Reporte de ocupación por fisioterapeuta y consultorio en un rango de fechas. | M | Admin |
| RF-33 | Reporte de inasistencias y cancelaciones (tasa, motivos). | M | Admin |
| RF-34 | Reporte de ingresos por periodo, servicio y método de pago. | S | Admin |
| RF-35 | Exportar los reportes a Excel/CSV y PDF. | S | Admin |
| RF-36 | Registrar en una bitácora quién creó, modificó o eliminó citas, pacientes y pagos (y cuándo). | M | Sistema |

## Portal del paciente
| ID | Requerimiento | Prioridad | Rol |
|---|---|---|---|
| RF-37 | El paciente puede registrarse en el portal (datos personales + correo verificado) o activar la cuenta que la clínica le creó. | M | Paciente |
| RF-38 | El paciente puede ver sus próximas citas, su historial de sesiones, sus pagos y su saldo. | M | Paciente |
| RF-39 | El paciente puede **reservar directamente** una cita en un horario disponible, sin aprobación de recepción (ver [[Módulos del sistema#M09 + M10 · Reserva y pago (portal)]]). | M | Paciente |
| RF-40 | El paciente puede ver el catálogo de servicios con su descripción, duración y precio vigente por modalidad. | M | Paciente |
| RF-41 | El paciente puede elegir **"cualquier fisioterapeuta"** (sin recargo) o **uno específico**; al elegirlo ve su perfil, especialidades y el **recargo vigente** antes de confirmar. | M | Paciente |
| RF-42 | El portal muestra solo horarios que cumplan todas las reglas: horario laboral, descansos, ausencias, feriados, horario de la clínica y ventana de reserva (RN-17). | M | Sistema |
| RF-43 | El paciente puede cancelar o reprogramar desde el portal respetando la política de cancelación (RN-06). | M | Paciente |
| RF-44 | Si el paciente no elige fisioterapeuta, el sistema asigna automáticamente al de menor carga ese día que ofrezca el servicio (RN-16). | M | Sistema |

## Pago en línea simulado (opcional para el paciente)
| ID | Requerimiento | Prioridad | Rol |
|---|---|---|---|
| RF-45 | Al confirmar una reserva, el paciente elige **pagar ahora en línea (simulado)** o **pagar en la clínica**. | M | Paciente |
| RF-46 | Si elige pagar en línea, el horario se retiene 10 min (`PENDIENTE_PAGO`) y se muestra un formulario de tarjeta simulado que valida formato (Luhn, vencimiento, CVV) y responde según las tarjetas de prueba. | M | Sistema |
| RF-47 | Pago aprobado → la cita pasa a `PROGRAMADA` y se envía un comprobante; retención vencida sin pago → la cita pasa a `EXPIRADA` y el horario se libera. | M | Sistema |
| RF-48 | Cada reserva genera una **orden** con líneas de sesión y, si aplica, de **recargo por elección de fisioterapeuta**. | M | Sistema |
| RF-49 | El administrador define precios por servicio y modalidad, y la tarifa de elección de cada fisioterapeuta, ambos con fecha de vigencia. | M | Admin |
| RF-50 | Al cancelar a tiempo una cita pagada en línea, el sistema registra un reembolso simulado. | S | Sistema |

## Clínica: dashboard, calendario y horarios
| ID | Requerimiento | Prioridad | Rol |
|---|---|---|---|
| RF-51 | Mostrar un **dashboard** con KPIs según el rol (citas del día, ocupación, ingresos, inasistencias, alertas). | M | Admin, Recepción, Fisio |
| RF-52 | Mostrar el **calendario** por día y semana en franjas de 15 min, con columnas por fisioterapeuta o consultorio, huecos libres, descansos y ausencias; crear una cita con clic y **reprogramar arrastrando**. | M | Recepción, Admin |
| RF-53 | Definir **descansos** dentro de cada bloque laboral y cambiar horarios con fecha de vigencia, avisando de las citas futuras afectadas. | M | Admin, Recepción |
| RF-54 | Administrar **feriados** y el horario de apertura de la clínica. | M | Admin |
| RF-55 | Cada fisioterapeuta tiene **su propio usuario** y solo ve su agenda y los expedientes de los pacientes que atiende. | M | Admin, Fisio |
| RF-56 | Un usuario puede tener varios roles (por ejemplo, fisioterapeuta y administrador). | S | Admin |
| RF-57 | El fisioterapeuta puede solicitar una ausencia y el administrador aprobarla o rechazarla. | S | Fisio, Admin |

## Extras de valor
| ID | Requerimiento | Prioridad | Rol |
|---|---|---|---|
| RF-58 | Cada cita tiene un **código de reserva y un QR** para hacer check-in en recepción. | S | Paciente, Recepción |
| RF-59 | El fisioterapeuta asigna un **programa de ejercicios para casa** que el paciente ve en el portal. | S | Fisio, Paciente |
| RF-60 | Tras una cita completada se envía una **encuesta de satisfacción** (1–5 estrellas + NPS). | S | Sistema, Paciente |
| RF-61 | Al registrarse, el paciente acepta el **aviso de privacidad y el consentimiento** (versión y fecha registradas). | M | Paciente |
| RF-62 | El paciente puede comprar **paquetes de sesiones** en el portal y usarlos en sus reservas. | S | Paciente |

---
**Total:** 62 RF (MVP = las de prioridad M). Agrupados por módulo en [[Módulos del sistema]]. Trazabilidad con casos de uso en [[Casos de uso#Trazabilidad]].
