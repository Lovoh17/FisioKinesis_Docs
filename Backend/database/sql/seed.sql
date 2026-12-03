-- =====================================================================
-- FisioAgenda · Datos semilla v0.2
-- Precios, horarios y tarifas son de EJEMPLO: confirmar con la clínica.
-- =====================================================================
USE fisioagenda;

INSERT INTO tipos_documento (codigo, nombre) VALUES
  ('DPI','Documento Personal de Identificación'),
  ('PASAPORTE','Pasaporte'),
  ('CUI_MENOR','CUI de menor de edad');

INSERT INTO roles (codigo, nombre) VALUES
  ('ADMIN','Administrador'),
  ('RECEPCION','Recepción'),
  ('FISIOTERAPEUTA','Fisioterapeuta'),
  ('PACIENTE','Paciente');

INSERT INTO departamentos (id, nombre) VALUES (1,'Guatemala');
INSERT INTO municipios (departamento_id, nombre) VALUES
  (1,'Guatemala'), (1,'Mixco'), (1,'Villa Nueva'), (1,'Santa Catarina Pinula'),
  (1,'San José Pinula'), (1,'Fraijanes'), (1,'Villa Canales'), (1,'San Miguel Petapa'),
  (1,'Chinautla'), (1,'Amatitlán');

INSERT INTO modalidades (codigo, nombre, buffer_min, requiere_consultorio, requiere_direccion) VALUES
  ('CLINICA',  'En clínica',  0, TRUE,  FALSE),
  ('DOMICILIO','A domicilio', 30, FALSE, TRUE),
  ('HOSPITAL', 'Hospitalario', 20, FALSE, TRUE);

INSERT INTO estados_cita (codigo, nombre, es_final, ocupa_agenda, color, orden) VALUES
  ('PENDIENTE_PAGO','Pendiente de pago', FALSE, TRUE,  '#F9A825', 1),
  ('PROGRAMADA',    'Programada',        FALSE, TRUE,  '#1E88E5', 2),
  ('CONFIRMADA',    'Confirmada',        FALSE, TRUE,  '#43A047', 3),
  ('EN_CURSO',      'En curso',          FALSE, TRUE,  '#8E24AA', 4),
  ('COMPLETADA',    'Completada',        TRUE,  FALSE, '#546E7A', 5),
  ('CANCELADA',     'Cancelada',         TRUE,  FALSE, '#E53935', 6),
  ('NO_ASISTIO',    'No asistió',        TRUE,  FALSE, '#6D4C41', 7),
  ('REPROGRAMADA',  'Reprogramada',      TRUE,  FALSE, '#90A4AE', 8),
  ('EXPIRADA',      'Expirada',          TRUE,  FALSE, '#BDBDBD', 9);

INSERT INTO transiciones_estado_cita (desde, hasta) VALUES
  ('PENDIENTE_PAGO','PROGRAMADA'), ('PENDIENTE_PAGO','CANCELADA'), ('PENDIENTE_PAGO','EXPIRADA'),
  ('PROGRAMADA','CONFIRMADA'), ('PROGRAMADA','EN_CURSO'), ('PROGRAMADA','CANCELADA'),
  ('PROGRAMADA','REPROGRAMADA'), ('PROGRAMADA','NO_ASISTIO'),
  ('CONFIRMADA','EN_CURSO'), ('CONFIRMADA','CANCELADA'),
  ('CONFIRMADA','REPROGRAMADA'), ('CONFIRMADA','NO_ASISTIO'),
  ('EN_CURSO','COMPLETADA');

INSERT INTO metodos_pago (codigo, nombre, en_linea) VALUES
  ('EFECTIVO','Efectivo', FALSE),
  ('TARJETA_POS','Tarjeta (POS en clínica)', FALSE),
  ('TRANSFERENCIA','Transferencia bancaria', FALSE),
  ('TARJETA_ONLINE','Tarjeta en línea (simulado)', TRUE);

INSERT INTO motivos_cancelacion (nombre, aplica_a) VALUES
  ('Enfermedad o malestar','PACIENTE'), ('Trabajo / compromiso','PACIENTE'),
  ('Problema de transporte','PACIENTE'), ('Mejoría, ya no necesita','PACIENTE'),
  ('Fisioterapeuta no disponible','CLINICA'), ('Cierre imprevisto de la clínica','CLINICA'),
  ('Pago en línea no completado','AMBOS'), ('Otro','AMBOS');

INSERT INTO tipos_ausencia (nombre) VALUES
  ('Vacaciones'), ('Incapacidad'), ('Capacitación'), ('Asunto personal'), ('Otro');

INSERT INTO consultorios (codigo, nombre) VALUES
  ('303','Clínica 303'), ('315','Clínica 315');

INSERT INTO especialidades (nombre) VALUES
  ('Neurológica'), ('Traumatológica / musculoesquelética'), ('Deportiva'),
  ('Pediátrica / neurodesarrollo'), ('Geriátrica'), ('Respiratoria'), ('Pre y post parto');

INSERT INTO tecnicas (nombre) VALUES
  ('Ultrasonido terapéutico'), ('Láser terapéutico'), ('TENS / electroestimulación'),
  ('Calor húmedo'), ('Crioterapia'), ('K-Taping'), ('Punción seca'), ('Cupping'),
  ('Ondas de choque'), ('Facilitación neuromuscular propioceptiva'), ('Masaje terapéutico'),
  ('Masaje deportivo'), ('Gimnasia terapéutica'), ('Neurodesarrollo'), ('Quiropraxia'),
  ('Acupuntura selectiva'), ('Manipulación vertebral');

INSERT INTO servicios (id, nombre, descripcion, duracion_min, reservable_online) VALUES
  (1,'Evaluación inicial','Valoración y plan de tratamiento', 60, TRUE),
  (2,'Sesión de fisioterapia','Sesión de tratamiento general', 60, TRUE),
  (3,'Punción seca','Tratamiento de puntos gatillo', 45, TRUE),
  (4,'Masaje deportivo / descarga','Recuperación muscular', 60, TRUE),
  (5,'Terapia de ondas de choque','Tendinopatías, fascitis', 30, TRUE),
  (6,'Neurodesarrollo infantil','Estimulación motora infantil', 60, FALSE);

INSERT INTO servicio_modalidad (servicio_id, modalidad) VALUES
  (1,'CLINICA'), (1,'DOMICILIO'), (1,'HOSPITAL'),
  (2,'CLINICA'), (2,'DOMICILIO'), (2,'HOSPITAL'),
  (3,'CLINICA'),
  (4,'CLINICA'),
  (5,'CLINICA'),
  (6,'CLINICA'), (6,'DOMICILIO');

-- PRECIOS DE EJEMPLO (GTQ)
INSERT INTO servicio_precios (servicio_id, modalidad, precio, vigente_desde) VALUES
  (1,'CLINICA',300.00,'2026-01-01'), (1,'DOMICILIO',450.00,'2026-01-01'), (1,'HOSPITAL',500.00,'2026-01-01'),
  (2,'CLINICA',250.00,'2026-01-01'), (2,'DOMICILIO',400.00,'2026-01-01'), (2,'HOSPITAL',450.00,'2026-01-01'),
  (3,'CLINICA',300.00,'2026-01-01'),
  (4,'CLINICA',275.00,'2026-01-01'),
  (5,'CLINICA',350.00,'2026-01-01'),
  (6,'CLINICA',275.00,'2026-01-01'), (6,'DOMICILIO',425.00,'2026-01-01');

INSERT INTO paquetes (nombre, servicio_id, sesiones, precio, vigencia_dias) VALUES
  ('Paquete 5 sesiones', 2, 5, 1125.00, 60),
  ('Paquete 10 sesiones', 2, 10, 2000.00, 90);

-- Horario de apertura supuesto (hora local)
INSERT INTO horarios_clinica (dia_semana, abre, cierra) VALUES
  (1,'07:00:00','19:00:00'), (2,'07:00:00','19:00:00'), (3,'07:00:00','19:00:00'),
  (4,'07:00:00','19:00:00'), (5,'07:00:00','19:00:00'), (6,'08:00:00','13:00:00');

-- Feriados de Guatemala: verificar cada año con el calendario oficial
INSERT INTO feriados (fecha, nombre, cierra_clinica) VALUES
  ('2026-12-24','Nochebuena (medio día)', FALSE),
  ('2026-12-25','Navidad', TRUE),
  ('2026-12-31','Fin de año (medio día)', FALSE),
  ('2027-01-01','Año Nuevo', TRUE),
  ('2027-03-25','Jueves Santo', TRUE),
  ('2027-03-26','Viernes Santo', TRUE),
  ('2027-03-27','Sábado Santo', TRUE),
  ('2027-05-01','Día del Trabajo', TRUE),
  ('2027-06-30','Día del Ejército', TRUE),
  ('2027-09-15','Día de la Independencia', TRUE),
  ('2027-10-20','Día de la Revolución', TRUE),
  ('2027-11-01','Día de Todos los Santos', TRUE),
  ('2027-12-24','Nochebuena (medio día)', FALSE),
  ('2027-12-25','Navidad', TRUE),
  ('2027-12-31','Fin de año (medio día)', FALSE);

INSERT INTO configuracion (clave, valor, tipo, descripcion) VALUES
  ('zona_horaria',                'America/Guatemala', 'STRING',  'Zona para mostrar fechas'),
  ('moneda',                      'GTQ',  'STRING',  'Moneda'),
  ('slot_minutos',                '15',   'INT',     'Granularidad de la agenda'),
  ('reserva_retencion_min',       '10',   'INT',     'RN-15: minutos que se retiene el horario mientras paga en línea'),
  ('reserva_anticipacion_min_h',  '2',    'INT',     'RN-17: horas mínimas de anticipación para reservar en el portal'),
  ('reserva_anticipacion_max_d',  '60',   'INT',     'RN-17: días máximos hacia adelante'),
  ('cancelacion_sin_penalidad_h', '24',   'INT',     'RN-06'),
  ('no_show_tolerancia_min',      '20',   'INT',     'RN-07'),
  ('no_show_limite',              '3',    'INT',     'RN-08'),
  ('no_show_ventana_dias',        '90',   'INT',     'RN-08'),
  ('plan_abandono_dias',          '30',   'INT',     'RN-09'),
  ('recordatorio_horas',          '[24,2]','JSON',   'RN-11'),
  ('nota_edicion_horas',          '48',   'INT',     'RN-13'),
  ('pago_online_habilitado',      'true', 'BOOL',    'RN-18: mostrar opción de pago en línea simulado'),
  ('asignacion_automatica',       'MENOR_CARGA', 'STRING', 'RN-16: cómo se elige fisio cuando el paciente no elige');
