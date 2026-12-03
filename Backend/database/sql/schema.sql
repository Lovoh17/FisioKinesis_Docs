-- =====================================================================
-- FisioAgenda · Esquema MySQL v0.2 (normalizado 3FN/FNBC)
-- Motor: MySQL 8.0.16+ · InnoDB · utf8mb4 · fechas DATETIME en UTC
-- Documentación: Vault-Fisiokinesis/03 Diseño/Esquema MySQL.md
--               Vault-Fisiokinesis/03 Diseño/Análisis crítico del modelo v0.1.md
-- Tablas propias de Laravel (personal_access_tokens, password_reset_tokens,
-- cache, jobs, failed_jobs) las crean sus migraciones y no están aquí.
-- Reglas usadas:
--   * Sin ON DELETE CASCADE en columnas usadas por CHECK o columnas generadas
--     (MySQL lo prohíbe); el borrado es lógico (activo / deleted_at).
--   * Catálogos pequeños con clave natural (codigo) → FK legibles.
-- =====================================================================

CREATE DATABASE IF NOT EXISTS fisioagenda
  CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE fisioagenda;

-- =====================================================================
-- 1. PERSONAS, SEGURIDAD Y GEOGRAFÍA
-- =====================================================================
CREATE TABLE tipos_documento (
  codigo  VARCHAR(15) PRIMARY KEY,               -- DPI, PASAPORTE, CUI_MENOR
  nombre  VARCHAR(60) NOT NULL
) ENGINE=InnoDB;

-- Supertipo: toda persona (paciente, fisioterapeuta, recepcionista, admin)
CREATE TABLE personas (
  id                BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nombres           VARCHAR(80) NOT NULL,
  apellidos         VARCHAR(80) NOT NULL,
  tipo_documento    VARCHAR(15) NULL,
  numero_documento  VARCHAR(30) NULL,
  fecha_nacimiento  DATE NULL,
  sexo              ENUM('F','M','X') NULL,
  created_at        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  deleted_at        DATETIME NULL,
  CONSTRAINT fk_persona_tipodoc FOREIGN KEY (tipo_documento) REFERENCES tipos_documento(codigo),
  CONSTRAINT chk_persona_doc CHECK ((tipo_documento IS NULL) = (numero_documento IS NULL)),
  UNIQUE KEY uq_persona_documento (tipo_documento, numero_documento),
  INDEX idx_persona_nombre (apellidos, nombres),
  FULLTEXT INDEX ftx_persona_nombre (nombres, apellidos)
) ENGINE=InnoDB;

-- Teléfonos y correos de contacto (0..n por persona)
CREATE TABLE persona_contactos (
  id               BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  persona_id       BIGINT UNSIGNED NOT NULL,
  tipo             ENUM('MOVIL','FIJO','EMAIL') NOT NULL,
  valor            VARCHAR(120) NOT NULL,
  es_whatsapp      BOOLEAN NOT NULL DEFAULT FALSE,
  es_principal     BOOLEAN NOT NULL DEFAULT FALSE,
  -- solo un contacto principal por persona y tipo (NULL no choca en UNIQUE)
  principal_unico  VARCHAR(40) GENERATED ALWAYS AS (IF(es_principal, CONCAT(persona_id, ':', tipo), NULL)) STORED,
  CONSTRAINT fk_contacto_persona FOREIGN KEY (persona_id) REFERENCES personas(id),
  CONSTRAINT chk_contacto_wa CHECK (es_whatsapp = FALSE OR tipo = 'MOVIL'),
  UNIQUE KEY uq_contacto (persona_id, tipo, valor),
  UNIQUE KEY uq_contacto_principal (principal_unico),
  INDEX idx_contacto_valor (valor)
) ENGINE=InnoDB;

CREATE TABLE roles (
  codigo  VARCHAR(20) PRIMARY KEY,               -- ADMIN, RECEPCION, FISIOTERAPEUTA, PACIENTE
  nombre  VARCHAR(60) NOT NULL
) ENGINE=InnoDB;

-- Credenciales de acceso (el email aquí es el de LOGIN; los de contacto van en persona_contactos)
CREATE TABLE usuarios (
  id                   BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  persona_id           BIGINT UNSIGNED NOT NULL UNIQUE,
  email                VARCHAR(120) NOT NULL UNIQUE,
  password_hash        VARCHAR(255) NOT NULL,
  email_verificado_at  DATETIME NULL,
  activo               BOOLEAN NOT NULL DEFAULT TRUE,
  intentos_fallidos    TINYINT UNSIGNED NOT NULL DEFAULT 0,
  bloqueado_hasta      DATETIME NULL,
  ultimo_login_at      DATETIME NULL,
  created_at           DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at           DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_usuario_persona FOREIGN KEY (persona_id) REFERENCES personas(id)
) ENGINE=InnoDB;

-- N:M — un usuario puede ser FISIOTERAPEUTA y ADMIN a la vez
CREATE TABLE usuario_rol (
  usuario_id   BIGINT UNSIGNED NOT NULL,
  rol          VARCHAR(20) NOT NULL,
  asignado_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (usuario_id, rol),
  CONSTRAINT fk_ur_usuario FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
  CONSTRAINT fk_ur_rol     FOREIGN KEY (rol)        REFERENCES roles(codigo)
) ENGINE=InnoDB;

CREATE TABLE dispositivos_push (
  id          BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  usuario_id  BIGINT UNSIGNED NOT NULL,
  token       VARCHAR(255) NOT NULL UNIQUE,
  plataforma  ENUM('ANDROID','IOS','WEB') NOT NULL,
  updated_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_push_usuario FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE departamentos (
  id      SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nombre  VARCHAR(60) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE municipios (
  id               SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  departamento_id  SMALLINT UNSIGNED NOT NULL,
  nombre           VARCHAR(80) NOT NULL,
  CONSTRAINT fk_muni_depto FOREIGN KEY (departamento_id) REFERENCES departamentos(id),
  UNIQUE KEY uq_municipio (departamento_id, nombre)
) ENGINE=InnoDB;

CREATE TABLE direcciones (
  id            BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  persona_id    BIGINT UNSIGNED NOT NULL,
  alias         VARCHAR(40) NOT NULL DEFAULT 'Casa',
  linea1        VARCHAR(200) NOT NULL,            -- ej. 12 calle 5-40, apto 3B
  referencia    VARCHAR(200) NULL,
  zona          TINYINT UNSIGNED NULL,
  municipio_id  SMALLINT UNSIGNED NOT NULL,
  latitud       DECIMAL(9,6) NULL,
  longitud      DECIMAL(9,6) NULL,
  es_principal  BOOLEAN NOT NULL DEFAULT FALSE,
  activo        BOOLEAN NOT NULL DEFAULT TRUE,
  created_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_dir_persona FOREIGN KEY (persona_id)   REFERENCES personas(id),
  CONSTRAINT fk_dir_muni    FOREIGN KEY (municipio_id) REFERENCES municipios(id),
  CONSTRAINT chk_dir_zona   CHECK (zona IS NULL OR zona BETWEEN 1 AND 25),
  INDEX idx_dir_persona (persona_id)
) ENGINE=InnoDB;

-- =====================================================================
-- 2. CATÁLOGOS Y CONFIGURACIÓN
-- =====================================================================
CREATE TABLE especialidades (
  id      SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nombre  VARCHAR(80) NOT NULL UNIQUE,
  activo  BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

CREATE TABLE consultorios (
  id      SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  codigo  VARCHAR(10) NOT NULL UNIQUE,
  nombre  VARCHAR(80) NOT NULL,
  activo  BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

CREATE TABLE modalidades (
  codigo                VARCHAR(15) PRIMARY KEY,   -- CLINICA, DOMICILIO, HOSPITAL
  nombre                VARCHAR(40) NOT NULL,
  buffer_min            SMALLINT UNSIGNED NOT NULL DEFAULT 0,   -- RN-04
  requiere_consultorio  BOOLEAN NOT NULL,
  requiere_direccion    BOOLEAN NOT NULL
) ENGINE=InnoDB;

CREATE TABLE servicios (
  id                 SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nombre             VARCHAR(100) NOT NULL UNIQUE,
  descripcion        VARCHAR(500) NULL,
  duracion_min       SMALLINT UNSIGNED NOT NULL,
  reservable_online  BOOLEAN NOT NULL DEFAULT TRUE,
  activo             BOOLEAN NOT NULL DEFAULT TRUE,
  CONSTRAINT chk_serv_duracion CHECK (duracion_min BETWEEN 15 AND 240 AND duracion_min % 15 = 0)
) ENGINE=InnoDB;

-- Corrige 1FN: antes era una columna SET
CREATE TABLE servicio_modalidad (
  servicio_id  SMALLINT UNSIGNED NOT NULL,
  modalidad    VARCHAR(15) NOT NULL,
  PRIMARY KEY (servicio_id, modalidad),
  CONSTRAINT fk_sm_servicio  FOREIGN KEY (servicio_id) REFERENCES servicios(id),
  CONSTRAINT fk_sm_modalidad FOREIGN KEY (modalidad)   REFERENCES modalidades(codigo)
) ENGINE=InnoDB;

-- Historial de precios por servicio y modalidad (GTQ)
CREATE TABLE servicio_precios (
  id             INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  servicio_id    SMALLINT UNSIGNED NOT NULL,
  modalidad      VARCHAR(15) NOT NULL,
  precio         DECIMAL(10,2) NOT NULL,
  vigente_desde  DATE NOT NULL,
  vigente_hasta  DATE NULL,
  CONSTRAINT fk_sp_sm FOREIGN KEY (servicio_id, modalidad) REFERENCES servicio_modalidad(servicio_id, modalidad),
  CONSTRAINT chk_sp_precio   CHECK (precio >= 0),
  CONSTRAINT chk_sp_vigencia CHECK (vigente_hasta IS NULL OR vigente_hasta >= vigente_desde),
  UNIQUE KEY uq_sp (servicio_id, modalidad, vigente_desde)
) ENGINE=InnoDB;

CREATE TABLE tecnicas (
  id      SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nombre  VARCHAR(100) NOT NULL UNIQUE,
  activo  BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

CREATE TABLE centros_hospitalarios (
  id            SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nombre        VARCHAR(120) NOT NULL UNIQUE,
  direccion     VARCHAR(200) NOT NULL,
  municipio_id  SMALLINT UNSIGNED NOT NULL,
  activo        BOOLEAN NOT NULL DEFAULT TRUE,
  CONSTRAINT fk_ch_muni FOREIGN KEY (municipio_id) REFERENCES municipios(id)
) ENGINE=InnoDB;

CREATE TABLE metodos_pago (
  codigo    VARCHAR(20) PRIMARY KEY,             -- EFECTIVO, TARJETA_POS, TRANSFERENCIA, TARJETA_ONLINE
  nombre    VARCHAR(60) NOT NULL,
  en_linea  BOOLEAN NOT NULL DEFAULT FALSE,
  activo    BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

CREATE TABLE estados_cita (
  codigo        VARCHAR(20) PRIMARY KEY,
  nombre        VARCHAR(40) NOT NULL,
  es_final      BOOLEAN NOT NULL,
  ocupa_agenda  BOOLEAN NOT NULL,                -- cuenta para traslapes
  color         CHAR(7) NOT NULL,
  orden         TINYINT UNSIGNED NOT NULL
) ENGINE=InnoDB;

-- Máquina de estados como datos (RN-10)
CREATE TABLE transiciones_estado_cita (
  desde  VARCHAR(20) NOT NULL,
  hasta  VARCHAR(20) NOT NULL,
  PRIMARY KEY (desde, hasta),
  CONSTRAINT fk_tec_desde FOREIGN KEY (desde) REFERENCES estados_cita(codigo),
  CONSTRAINT fk_tec_hasta FOREIGN KEY (hasta) REFERENCES estados_cita(codigo)
) ENGINE=InnoDB;

CREATE TABLE motivos_cancelacion (
  id        SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nombre    VARCHAR(100) NOT NULL UNIQUE,
  aplica_a  ENUM('PACIENTE','CLINICA','AMBOS') NOT NULL DEFAULT 'AMBOS'
) ENGINE=InnoDB;

CREATE TABLE tipos_ausencia (
  id      SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nombre  VARCHAR(60) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE configuracion (
  clave        VARCHAR(60) PRIMARY KEY,
  valor        VARCHAR(255) NOT NULL,
  tipo         ENUM('INT','DECIMAL','BOOL','STRING','JSON') NOT NULL DEFAULT 'STRING',
  descripcion  VARCHAR(255) NULL
) ENGINE=InnoDB;

CREATE TABLE feriados (
  fecha           DATE PRIMARY KEY,
  nombre          VARCHAR(100) NOT NULL,
  cierra_clinica  BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

-- Horario de apertura de la clínica (hora local). Día ausente = cerrado.
CREATE TABLE horarios_clinica (
  dia_semana  TINYINT UNSIGNED PRIMARY KEY,      -- 1 = lunes … 7 = domingo
  abre        TIME NOT NULL,
  cierra      TIME NOT NULL,
  CONSTRAINT chk_hc_dia   CHECK (dia_semana BETWEEN 1 AND 7),
  CONSTRAINT chk_hc_horas CHECK (cierra > abre)
) ENGINE=InnoDB;

-- =====================================================================
-- 3. PERSONAL, TARIFAS Y DISPONIBILIDAD
-- =====================================================================
CREATE TABLE fisioterapeutas (
  id                      BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  persona_id              BIGINT UNSIGNED NOT NULL UNIQUE,
  numero_colegiado        VARCHAR(30) NULL UNIQUE,
  titulo                  VARCHAR(40) NOT NULL DEFAULT 'Lic.',
  biografia               VARCHAR(1000) NULL,
  foto_url                VARCHAR(500) NULL,
  atiende_domicilio       BOOLEAN NOT NULL DEFAULT FALSE,
  acepta_reserva_online   BOOLEAN NOT NULL DEFAULT TRUE,
  color_agenda            CHAR(7) NOT NULL DEFAULT '#2E7D32',
  activo                  BOOLEAN NOT NULL DEFAULT TRUE,
  CONSTRAINT fk_fisio_persona FOREIGN KEY (persona_id) REFERENCES personas(id)
) ENGINE=InnoDB;

CREATE TABLE fisioterapeuta_especialidad (
  fisioterapeuta_id  BIGINT UNSIGNED NOT NULL,
  especialidad_id    SMALLINT UNSIGNED NOT NULL,
  PRIMARY KEY (fisioterapeuta_id, especialidad_id),
  CONSTRAINT fk_fe_fisio FOREIGN KEY (fisioterapeuta_id) REFERENCES fisioterapeutas(id) ON DELETE CASCADE,
  CONSTRAINT fk_fe_esp   FOREIGN KEY (especialidad_id)   REFERENCES especialidades(id)
) ENGINE=InnoDB;

-- Qué servicios ofrece cada fisioterapeuta (filtro del portal)
CREATE TABLE fisioterapeuta_servicio (
  fisioterapeuta_id  BIGINT UNSIGNED NOT NULL,
  servicio_id        SMALLINT UNSIGNED NOT NULL,
  PRIMARY KEY (fisioterapeuta_id, servicio_id),
  CONSTRAINT fk_fs_fisio    FOREIGN KEY (fisioterapeuta_id) REFERENCES fisioterapeutas(id) ON DELETE CASCADE,
  CONSTRAINT fk_fs_servicio FOREIGN KEY (servicio_id)       REFERENCES servicios(id)
) ENGINE=InnoDB;

-- Recargo por elegir a un fisioterapeuta específico (RN-16), con historial
CREATE TABLE tarifas_eleccion_fisio (
  id                 INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  fisioterapeuta_id  BIGINT UNSIGNED NOT NULL,
  monto              DECIMAL(10,2) NOT NULL,
  vigente_desde      DATE NOT NULL,
  vigente_hasta      DATE NULL,
  CONSTRAINT fk_tef_fisio FOREIGN KEY (fisioterapeuta_id) REFERENCES fisioterapeutas(id),
  CONSTRAINT chk_tef_monto    CHECK (monto >= 0),
  CONSTRAINT chk_tef_vigencia CHECK (vigente_hasta IS NULL OR vigente_hasta >= vigente_desde),
  UNIQUE KEY uq_tef (fisioterapeuta_id, vigente_desde)
) ENGINE=InnoDB;

-- Bloques de trabajo semanales (hora LOCAL). Varios bloques por día permitidos.
CREATE TABLE horarios_laborales (
  id                 BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  fisioterapeuta_id  BIGINT UNSIGNED NOT NULL,
  dia_semana         TINYINT UNSIGNED NOT NULL,
  hora_inicio        TIME NOT NULL,
  hora_fin           TIME NOT NULL,
  vigente_desde      DATE NOT NULL,
  vigente_hasta      DATE NULL,
  CONSTRAINT fk_hl_fisio FOREIGN KEY (fisioterapeuta_id) REFERENCES fisioterapeutas(id),
  CONSTRAINT chk_hl_dia      CHECK (dia_semana BETWEEN 1 AND 7),
  CONSTRAINT chk_hl_horas    CHECK (hora_fin > hora_inicio),
  CONSTRAINT chk_hl_vigencia CHECK (vigente_hasta IS NULL OR vigente_hasta >= vigente_desde),
  INDEX idx_hl_fisio_dia (fisioterapeuta_id, dia_semana)
) ENGINE=InnoDB;

-- Descansos dentro de un bloque (almuerzo, pausa)
CREATE TABLE descansos (
  id                  BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  horario_laboral_id  BIGINT UNSIGNED NOT NULL,
  hora_inicio         TIME NOT NULL,
  hora_fin            TIME NOT NULL,
  descripcion         VARCHAR(60) NOT NULL DEFAULT 'Almuerzo',
  CONSTRAINT fk_desc_hl FOREIGN KEY (horario_laboral_id) REFERENCES horarios_laborales(id) ON DELETE CASCADE,
  CONSTRAINT chk_desc_horas CHECK (hora_fin > hora_inicio)
) ENGINE=InnoDB;

CREATE TABLE fisioterapeuta_ausencias (
  id                 BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  fisioterapeuta_id  BIGINT UNSIGNED NOT NULL,
  tipo_ausencia_id   SMALLINT UNSIGNED NOT NULL,
  inicio             DATETIME NOT NULL,          -- UTC
  fin                DATETIME NOT NULL,          -- UTC
  motivo             VARCHAR(150) NULL,
  estado             ENUM('SOLICITADA','APROBADA','RECHAZADA') NOT NULL DEFAULT 'APROBADA',
  registrado_por     BIGINT UNSIGNED NOT NULL,
  aprobado_por       BIGINT UNSIGNED NULL,
  created_at         DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_fa_fisio     FOREIGN KEY (fisioterapeuta_id) REFERENCES fisioterapeutas(id),
  CONSTRAINT fk_fa_tipo      FOREIGN KEY (tipo_ausencia_id)  REFERENCES tipos_ausencia(id),
  CONSTRAINT fk_fa_registro  FOREIGN KEY (registrado_por)    REFERENCES usuarios(id),
  CONSTRAINT fk_fa_aprobador FOREIGN KEY (aprobado_por)      REFERENCES usuarios(id),
  CONSTRAINT chk_fa_rango CHECK (fin > inicio),
  INDEX idx_fa_fisio_rango (fisioterapeuta_id, inicio, fin)
) ENGINE=InnoDB;

CREATE TABLE consultorio_bloqueos (
  id              BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  consultorio_id  SMALLINT UNSIGNED NOT NULL,
  inicio          DATETIME NOT NULL,
  fin             DATETIME NOT NULL,
  motivo          VARCHAR(150) NULL,
  registrado_por  BIGINT UNSIGNED NOT NULL,
  created_at      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_cb_cons    FOREIGN KEY (consultorio_id) REFERENCES consultorios(id),
  CONSTRAINT fk_cb_usuario FOREIGN KEY (registrado_por) REFERENCES usuarios(id),
  CONSTRAINT chk_cb_rango CHECK (fin > inicio),
  INDEX idx_cb_cons_rango (consultorio_id, inicio, fin)
) ENGINE=InnoDB;

-- =====================================================================
-- 4. PACIENTES
-- =====================================================================
CREATE TABLE pacientes (
  id                      BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  persona_id              BIGINT UNSIGNED NOT NULL UNIQUE,
  codigo_expediente       CHAR(10) NOT NULL UNIQUE,     -- ej. FK-000123
  origen                  ENUM('RECEPCION','PORTAL') NOT NULL,
  medico_referente        VARCHAR(120) NULL,
  diagnostico_referencia  VARCHAR(255) NULL,
  observaciones           TEXT NULL,
  activo                  BOOLEAN NOT NULL DEFAULT TRUE,
  created_at              DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at              DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_pac_persona FOREIGN KEY (persona_id) REFERENCES personas(id)
) ENGINE=InnoDB;

CREATE TABLE contactos_emergencia (
  id           BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  paciente_id  BIGINT UNSIGNED NOT NULL,
  nombre       VARCHAR(120) NOT NULL,
  parentesco   VARCHAR(40) NOT NULL,
  telefono     VARCHAR(20) NOT NULL,
  CONSTRAINT fk_ce_paciente FOREIGN KEY (paciente_id) REFERENCES pacientes(id)
) ENGINE=InnoDB;

-- Corrige 1FN: una fila por alergia / cirugía / enfermedad / medicamento
CREATE TABLE paciente_condiciones (
  id              BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  paciente_id     BIGINT UNSIGNED NOT NULL,
  tipo            ENUM('ALERGIA','CIRUGIA','ENFERMEDAD_CRONICA','MEDICAMENTO','LESION_PREVIA','OTRO') NOT NULL,
  descripcion     VARCHAR(255) NOT NULL,
  fecha           DATE NULL,
  activo          BOOLEAN NOT NULL DEFAULT TRUE,
  registrado_por  BIGINT UNSIGNED NOT NULL,
  created_at      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_pc_paciente FOREIGN KEY (paciente_id)    REFERENCES pacientes(id),
  CONSTRAINT fk_pc_usuario  FOREIGN KEY (registrado_por) REFERENCES usuarios(id),
  INDEX idx_pc_paciente_tipo (paciente_id, tipo)
) ENGINE=InnoDB;

CREATE TABLE archivos_paciente (
  id               BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  paciente_id      BIGINT UNSIGNED NOT NULL,
  nombre_original  VARCHAR(255) NOT NULL,
  ruta             VARCHAR(500) NOT NULL,
  mime             VARCHAR(100) NOT NULL,
  tamano_bytes     INT UNSIGNED NOT NULL,
  subido_por       BIGINT UNSIGNED NOT NULL,
  created_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_ap_paciente FOREIGN KEY (paciente_id) REFERENCES pacientes(id),
  CONSTRAINT fk_ap_usuario  FOREIGN KEY (subido_por)  REFERENCES usuarios(id),
  CONSTRAINT chk_ap_tamano  CHECK (tamano_bytes <= 10485760)
) ENGINE=InnoDB;

CREATE TABLE consentimientos (
  id           BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  paciente_id  BIGINT UNSIGNED NOT NULL,
  tipo         ENUM('PRIVACIDAD','TRATAMIENTO','TERMINOS_PORTAL') NOT NULL,
  version      VARCHAR(10) NOT NULL,
  aceptado_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  ip           VARCHAR(45) NULL,
  CONSTRAINT fk_cons_paciente FOREIGN KEY (paciente_id) REFERENCES pacientes(id),
  UNIQUE KEY uq_consentimiento (paciente_id, tipo, version)
) ENGINE=InnoDB;

-- =====================================================================
-- 5. TRATAMIENTO Y AGENDA
-- =====================================================================
CREATE TABLE planes_tratamiento (
  id                   BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  paciente_id          BIGINT UNSIGNED NOT NULL,
  fisioterapeuta_id    BIGINT UNSIGNED NOT NULL,
  diagnostico          VARCHAR(255) NOT NULL,
  objetivo             VARCHAR(255) NULL,
  sesiones_prescritas  SMALLINT UNSIGNED NOT NULL,     -- las realizadas se calculan (v_plan_progreso)
  estado               ENUM('ACTIVO','COMPLETADO','ABANDONADO','DERIVADO') NOT NULL DEFAULT 'ACTIVO',
  fecha_inicio         DATE NOT NULL,
  fecha_cierre         DATE NULL,
  motivo_cierre        VARCHAR(255) NULL,
  created_at           DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at           DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_plan_paciente FOREIGN KEY (paciente_id)       REFERENCES pacientes(id),
  CONSTRAINT fk_plan_fisio    FOREIGN KEY (fisioterapeuta_id) REFERENCES fisioterapeutas(id),
  CONSTRAINT chk_plan_sesiones CHECK (sesiones_prescritas BETWEEN 1 AND 100),
  CONSTRAINT chk_plan_fechas   CHECK (fecha_cierre IS NULL OR fecha_cierre >= fecha_inicio),
  INDEX idx_plan_paciente (paciente_id, estado)
) ENGINE=InnoDB;

CREATE TABLE citas (
  id                      BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  codigo_reserva          CHAR(8) NOT NULL UNIQUE,      -- visible al paciente (QR / check-in)
  paciente_id             BIGINT UNSIGNED NOT NULL,
  fisioterapeuta_id       BIGINT UNSIGNED NOT NULL,
  servicio_id             SMALLINT UNSIGNED NOT NULL,
  modalidad               VARCHAR(15) NOT NULL,
  plan_id                 BIGINT UNSIGNED NULL,
  consultorio_id          SMALLINT UNSIGNED NULL,       -- CLINICA
  direccion_id            BIGINT UNSIGNED NULL,         -- DOMICILIO
  centro_hospitalario_id  SMALLINT UNSIGNED NULL,       -- HOSPITAL
  habitacion              VARCHAR(20) NULL,
  inicio                  DATETIME NOT NULL,            -- UTC
  fin                     DATETIME NOT NULL,            -- UTC
  buffer_antes_min        SMALLINT UNSIGNED NOT NULL DEFAULT 0,   -- snapshot de modalidades.buffer_min
  buffer_despues_min      SMALLINT UNSIGNED NOT NULL DEFAULT 0,
  bloqueo_inicio          DATETIME GENERATED ALWAYS AS (inicio - INTERVAL buffer_antes_min MINUTE) STORED,
  bloqueo_fin             DATETIME GENERATED ALWAYS AS (fin + INTERVAL buffer_despues_min MINUTE) STORED,
  estado                  VARCHAR(20) NOT NULL DEFAULT 'PROGRAMADA',
  canal_reserva           ENUM('RECEPCION','PORTAL') NOT NULL,
  fisio_elegido           BOOLEAN NOT NULL DEFAULT FALSE,   -- el paciente pidió a este fisio (genera recargo)
  reserva_expira_en       DATETIME NULL,                    -- retención mientras paga en línea
  cita_origen_id          BIGINT UNSIGNED NULL,
  notas                   VARCHAR(500) NULL,
  creado_por              BIGINT UNSIGNED NOT NULL,
  version                 INT UNSIGNED NOT NULL DEFAULT 1,
  created_at              DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at              DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_cita_paciente  FOREIGN KEY (paciente_id)            REFERENCES pacientes(id),
  CONSTRAINT fk_cita_fisio     FOREIGN KEY (fisioterapeuta_id)      REFERENCES fisioterapeutas(id),
  CONSTRAINT fk_cita_sm        FOREIGN KEY (servicio_id, modalidad) REFERENCES servicio_modalidad(servicio_id, modalidad),
  CONSTRAINT fk_cita_plan      FOREIGN KEY (plan_id)                REFERENCES planes_tratamiento(id),
  CONSTRAINT fk_cita_cons      FOREIGN KEY (consultorio_id)         REFERENCES consultorios(id),
  CONSTRAINT fk_cita_dir       FOREIGN KEY (direccion_id)           REFERENCES direcciones(id),
  CONSTRAINT fk_cita_hosp      FOREIGN KEY (centro_hospitalario_id) REFERENCES centros_hospitalarios(id),
  CONSTRAINT fk_cita_estado    FOREIGN KEY (estado)                 REFERENCES estados_cita(codigo),
  CONSTRAINT fk_cita_origen    FOREIGN KEY (cita_origen_id)         REFERENCES citas(id),
  CONSTRAINT fk_cita_creador   FOREIGN KEY (creado_por)             REFERENCES usuarios(id),
  CONSTRAINT chk_cita_rango CHECK (fin > inicio),
  -- RN-05: cada modalidad exige exactamente su lugar
  CONSTRAINT chk_cita_lugar CHECK (
       (modalidad = 'CLINICA'   AND consultorio_id IS NOT NULL AND direccion_id IS NULL     AND centro_hospitalario_id IS NULL)
    OR (modalidad = 'DOMICILIO' AND consultorio_id IS NULL     AND direccion_id IS NOT NULL AND centro_hospitalario_id IS NULL)
    OR (modalidad = 'HOSPITAL'  AND consultorio_id IS NULL     AND direccion_id IS NULL     AND centro_hospitalario_id IS NOT NULL)
  ),
  CONSTRAINT chk_cita_retencion CHECK (estado <> 'PENDIENTE_PAGO' OR reserva_expira_en IS NOT NULL),
  INDEX idx_cita_fisio_bloqueo (fisioterapeuta_id, bloqueo_inicio, bloqueo_fin),
  INDEX idx_cita_cons_rango    (consultorio_id, inicio, fin),
  INDEX idx_cita_pac_inicio    (paciente_id, inicio),
  INDEX idx_cita_estado_inicio (estado, inicio),
  INDEX idx_cita_plan          (plan_id)
) ENGINE=InnoDB;

-- 1:1 opcional — solo citas canceladas (evita columnas casi siempre NULL)
CREATE TABLE cita_cancelaciones (
  cita_id        BIGINT UNSIGNED PRIMARY KEY,
  motivo_id      SMALLINT UNSIGNED NOT NULL,
  detalle        VARCHAR(255) NULL,
  cancelado_por  ENUM('PACIENTE','CLINICA') NOT NULL,
  es_tardia      BOOLEAN NOT NULL DEFAULT FALSE,   -- RN-06
  usuario_id     BIGINT UNSIGNED NULL,
  created_at     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_cc_cita    FOREIGN KEY (cita_id)    REFERENCES citas(id),
  CONSTRAINT fk_cc_motivo  FOREIGN KEY (motivo_id)  REFERENCES motivos_cancelacion(id),
  CONSTRAINT fk_cc_usuario FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
) ENGINE=InnoDB;

-- 1:1 opcional — solo citas con llegada
CREATE TABLE cita_asistencias (
  cita_id         BIGINT UNSIGNED PRIMARY KEY,
  check_in_at     DATETIME NOT NULL,
  inicio_real     DATETIME NULL,
  fin_real        DATETIME NULL,
  registrado_por  BIGINT UNSIGNED NOT NULL,
  CONSTRAINT fk_ca_cita    FOREIGN KEY (cita_id)        REFERENCES citas(id),
  CONSTRAINT fk_ca_usuario FOREIGN KEY (registrado_por) REFERENCES usuarios(id),
  CONSTRAINT chk_ca_tiempos CHECK (fin_real IS NULL OR inicio_real IS NULL OR fin_real >= inicio_real)
) ENGINE=InnoDB;

CREATE TABLE cita_historial (
  id               BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  cita_id          BIGINT UNSIGNED NOT NULL,
  estado_anterior  VARCHAR(20) NULL,
  estado_nuevo     VARCHAR(20) NOT NULL,
  usuario_id       BIGINT UNSIGNED NULL,           -- NULL = sistema (jobs)
  comentario       VARCHAR(255) NULL,
  created_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_ch_cita     FOREIGN KEY (cita_id)         REFERENCES citas(id),
  CONSTRAINT fk_ch_anterior FOREIGN KEY (estado_anterior) REFERENCES estados_cita(codigo),
  CONSTRAINT fk_ch_nuevo    FOREIGN KEY (estado_nuevo)    REFERENCES estados_cita(codigo),
  CONSTRAINT fk_ch_usuario  FOREIGN KEY (usuario_id)      REFERENCES usuarios(id),
  INDEX idx_ch_cita (cita_id)
) ENGINE=InnoDB;

CREATE TABLE lista_espera (
  id                 BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  paciente_id        BIGINT UNSIGNED NOT NULL,
  servicio_id        SMALLINT UNSIGNED NOT NULL,
  modalidad          VARCHAR(15) NOT NULL,
  fisioterapeuta_id  BIGINT UNSIGNED NULL,         -- NULL = cualquiera
  fecha_desde        DATE NOT NULL,
  fecha_hasta        DATE NOT NULL,
  franja             ENUM('MANANA','TARDE','CUALQUIERA') NOT NULL DEFAULT 'CUALQUIERA',
  estado             ENUM('ACTIVA','NOTIFICADA','ATENDIDA','CANCELADA') NOT NULL DEFAULT 'ACTIVA',
  created_at         DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_le_paciente FOREIGN KEY (paciente_id)            REFERENCES pacientes(id),
  CONSTRAINT fk_le_sm       FOREIGN KEY (servicio_id, modalidad) REFERENCES servicio_modalidad(servicio_id, modalidad),
  CONSTRAINT fk_le_fisio    FOREIGN KEY (fisioterapeuta_id)      REFERENCES fisioterapeutas(id),
  CONSTRAINT chk_le_fechas CHECK (fecha_hasta >= fecha_desde),
  INDEX idx_le_estado (estado, fecha_desde)
) ENGINE=InnoDB;

-- =====================================================================
-- 6. REGISTRO CLÍNICO
-- =====================================================================
-- Sin plan_id ni fisioterapeuta_id: se obtienen de la cita (corrige 3FN)
CREATE TABLE notas_evolucion (
  id             BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  cita_id        BIGINT UNSIGNED NOT NULL UNIQUE,
  eva_inicial    TINYINT UNSIGNED NULL,
  eva_final      TINYINT UNSIGNED NULL,
  observaciones  TEXT NULL,
  indicaciones   TEXT NULL,
  bloqueada_at   DATETIME NULL,                    -- RN-13
  created_at     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_ne_cita FOREIGN KEY (cita_id) REFERENCES citas(id),
  CONSTRAINT chk_ne_eva CHECK ((eva_inicial IS NULL OR eva_inicial <= 10) AND (eva_final IS NULL OR eva_final <= 10))
) ENGINE=InnoDB;

CREATE TABLE nota_tecnica (
  nota_id     BIGINT UNSIGNED NOT NULL,
  tecnica_id  SMALLINT UNSIGNED NOT NULL,
  PRIMARY KEY (nota_id, tecnica_id),
  CONSTRAINT fk_nt_nota    FOREIGN KEY (nota_id)    REFERENCES notas_evolucion(id) ON DELETE CASCADE,
  CONSTRAINT fk_nt_tecnica FOREIGN KEY (tecnica_id) REFERENCES tecnicas(id)
) ENGINE=InnoDB;

CREATE TABLE notas_adendum (
  id          BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nota_id     BIGINT UNSIGNED NOT NULL,
  texto       TEXT NOT NULL,
  autor_id    BIGINT UNSIGNED NOT NULL,
  created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_na_nota  FOREIGN KEY (nota_id)  REFERENCES notas_evolucion(id),
  CONSTRAINT fk_na_autor FOREIGN KEY (autor_id) REFERENCES usuarios(id)
) ENGINE=InnoDB;

-- Programa de ejercicios para casa (visible en el portal)
CREATE TABLE ejercicios (
  id           SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nombre       VARCHAR(100) NOT NULL UNIQUE,
  descripcion  TEXT NULL,
  video_url    VARCHAR(500) NULL,
  imagen_url   VARCHAR(500) NULL,
  activo       BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

CREATE TABLE nota_ejercicios (
  nota_id       BIGINT UNSIGNED NOT NULL,
  ejercicio_id  SMALLINT UNSIGNED NOT NULL,
  series        TINYINT UNSIGNED NULL,
  repeticiones  TINYINT UNSIGNED NULL,
  frecuencia    VARCHAR(60) NULL,                  -- ej. "2 veces al día"
  indicaciones  VARCHAR(255) NULL,
  PRIMARY KEY (nota_id, ejercicio_id),
  CONSTRAINT fk_nej_nota      FOREIGN KEY (nota_id)      REFERENCES notas_evolucion(id) ON DELETE CASCADE,
  CONSTRAINT fk_nej_ejercicio FOREIGN KEY (ejercicio_id) REFERENCES ejercicios(id)
) ENGINE=InnoDB;

-- =====================================================================
-- 7. FINANZAS: paquetes, órdenes, pagos y pago en línea SIMULADO
-- =====================================================================
-- Catálogo de paquetes (producto)
CREATE TABLE paquetes (
  id              SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nombre          VARCHAR(100) NOT NULL UNIQUE,
  servicio_id     SMALLINT UNSIGNED NOT NULL,
  sesiones        SMALLINT UNSIGNED NOT NULL,
  precio          DECIMAL(10,2) NOT NULL,
  vigencia_dias   SMALLINT UNSIGNED NOT NULL DEFAULT 90,
  vendible_online BOOLEAN NOT NULL DEFAULT TRUE,
  activo          BOOLEAN NOT NULL DEFAULT TRUE,
  CONSTRAINT fk_paq_servicio FOREIGN KEY (servicio_id) REFERENCES servicios(id),
  CONSTRAINT chk_paq_sesiones CHECK (sesiones > 0),
  CONSTRAINT chk_paq_precio   CHECK (precio >= 0)
) ENGINE=InnoDB;

-- Compra de un paquete por un paciente (sesiones_compradas = snapshot del catálogo)
CREATE TABLE paquetes_paciente (
  id                  BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  paquete_id          SMALLINT UNSIGNED NOT NULL,
  paciente_id         BIGINT UNSIGNED NOT NULL,
  sesiones_compradas  SMALLINT UNSIGNED NOT NULL,
  fecha_compra        DATE NOT NULL,
  vence_en            DATE NOT NULL,
  estado              ENUM('ACTIVO','VENCIDO','ANULADO') NOT NULL DEFAULT 'ACTIVO',
  CONSTRAINT fk_pp_paquete  FOREIGN KEY (paquete_id)  REFERENCES paquetes(id),
  CONSTRAINT fk_pp_paciente FOREIGN KEY (paciente_id) REFERENCES pacientes(id),
  CONSTRAINT chk_pp_fechas CHECK (vence_en >= fecha_compra),
  INDEX idx_pp_paciente (paciente_id, estado)
) ENGINE=InnoDB;

-- Cada sesión consumida de un paquete (las usadas se CUENTAN, no se guardan)
CREATE TABLE paquete_consumos (
  id                   BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  paquete_paciente_id  BIGINT UNSIGNED NOT NULL,
  cita_id              BIGINT UNSIGNED NOT NULL UNIQUE,
  created_at           DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_pcon_pp   FOREIGN KEY (paquete_paciente_id) REFERENCES paquetes_paciente(id),
  CONSTRAINT fk_pcon_cita FOREIGN KEY (cita_id)             REFERENCES citas(id)
) ENGINE=InnoDB;

-- Lo que el paciente debe (el total se calcula en v_orden_saldo)
CREATE TABLE ordenes (
  id           BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  numero       VARCHAR(20) NOT NULL UNIQUE,        -- ej. ORD-2026-000123
  paciente_id  BIGINT UNSIGNED NOT NULL,
  estado       ENUM('ABIERTA','ANULADA','EXPIRADA') NOT NULL DEFAULT 'ABIERTA',
  canal        ENUM('RECEPCION','PORTAL') NOT NULL,
  creado_por   BIGINT UNSIGNED NOT NULL,
  created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_ord_paciente FOREIGN KEY (paciente_id) REFERENCES pacientes(id),
  CONSTRAINT fk_ord_usuario  FOREIGN KEY (creado_por)  REFERENCES usuarios(id),
  INDEX idx_ord_paciente (paciente_id, estado)
) ENGINE=InnoDB;

CREATE TABLE orden_detalles (
  id                   BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  orden_id             BIGINT UNSIGNED NOT NULL,
  concepto             ENUM('SESION','RECARGO_ELECCION_FISIO','PAQUETE','DESCUENTO') NOT NULL,
  cita_id              BIGINT UNSIGNED NULL,
  paquete_paciente_id  BIGINT UNSIGNED NULL,
  descripcion          VARCHAR(150) NOT NULL,
  cantidad             SMALLINT NOT NULL DEFAULT 1,
  precio_unitario      DECIMAL(10,2) NOT NULL,      -- snapshot del precio vigente
  CONSTRAINT fk_od_orden   FOREIGN KEY (orden_id)            REFERENCES ordenes(id),
  CONSTRAINT fk_od_cita    FOREIGN KEY (cita_id)             REFERENCES citas(id),
  CONSTRAINT fk_od_paquete FOREIGN KEY (paquete_paciente_id) REFERENCES paquetes_paciente(id),
  CONSTRAINT chk_od_concepto CHECK (
       (concepto IN ('SESION','RECARGO_ELECCION_FISIO') AND cita_id IS NOT NULL AND paquete_paciente_id IS NULL AND precio_unitario >= 0)
    OR (concepto = 'PAQUETE'   AND paquete_paciente_id IS NOT NULL AND cita_id IS NULL AND precio_unitario >= 0)
    OR (concepto = 'DESCUENTO' AND precio_unitario < 0)
  ),
  CONSTRAINT chk_od_cantidad CHECK (cantidad > 0),
  UNIQUE KEY uq_od_cita_concepto (cita_id, concepto),   -- no cobrar dos veces lo mismo
  INDEX idx_od_orden (orden_id)
) ENGINE=InnoDB;

CREATE TABLE pagos (
  id              BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  orden_id        BIGINT UNSIGNED NOT NULL,
  metodo          VARCHAR(20) NOT NULL,
  monto           DECIMAL(10,2) NOT NULL,
  estado          ENUM('PENDIENTE','APROBADO','RECHAZADO','ANULADO','REEMBOLSADO') NOT NULL DEFAULT 'PENDIENTE',
  referencia      VARCHAR(80) NULL,
  registrado_por  BIGINT UNSIGNED NULL,            -- NULL = pago del paciente en el portal
  pagado_at       DATETIME NULL,
  created_at      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_pago_orden   FOREIGN KEY (orden_id)       REFERENCES ordenes(id),
  CONSTRAINT fk_pago_metodo  FOREIGN KEY (metodo)         REFERENCES metodos_pago(codigo),
  CONSTRAINT fk_pago_usuario FOREIGN KEY (registrado_por) REFERENCES usuarios(id),
  CONSTRAINT chk_pago_monto  CHECK (monto > 0),
  CONSTRAINT chk_pago_fecha  CHECK (estado <> 'APROBADO' OR pagado_at IS NOT NULL),
  INDEX idx_pago_orden (orden_id),
  INDEX idx_pago_fecha (pagado_at)
) ENGINE=InnoDB;

-- Bitácora del simulador de pasarela. NUNCA se guarda el número completo ni el CVV.
CREATE TABLE transacciones_simuladas (
  id                   BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  pago_id              BIGINT UNSIGNED NOT NULL,
  tipo                 ENUM('AUTORIZACION','REEMBOLSO') NOT NULL DEFAULT 'AUTORIZACION',
  marca                ENUM('VISA','MASTERCARD','AMEX','OTRA') NOT NULL,
  ultimos4             CHAR(4) NOT NULL,
  titular              VARCHAR(80) NOT NULL,
  resultado            ENUM('APROBADA','RECHAZADA') NOT NULL,
  codigo_respuesta     VARCHAR(10) NOT NULL,       -- 00 aprobada, 05 rechazada, 51 fondos insuficientes…
  codigo_autorizacion  VARCHAR(12) NULL,
  mensaje              VARCHAR(255) NOT NULL,
  created_at           DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_ts_pago FOREIGN KEY (pago_id) REFERENCES pagos(id),
  CONSTRAINT chk_ts_ultimos4 CHECK (ultimos4 REGEXP '^[0-9]{4}$'),
  CONSTRAINT chk_ts_auth CHECK (resultado <> 'APROBADA' OR codigo_autorizacion IS NOT NULL)
) ENGINE=InnoDB;

-- =====================================================================
-- 8. NOTIFICACIONES, ENLACES Y SATISFACCIÓN
-- =====================================================================
CREATE TABLE notificaciones (
  id                BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  persona_id        BIGINT UNSIGNED NOT NULL,      -- destinatario
  cita_id           BIGINT UNSIGNED NULL,
  tipo              ENUM('RECORDATORIO_24H','RECORDATORIO_2H','CITA_CREADA','CITA_CAMBIADA',
                         'CITA_CANCELADA','PAGO_APROBADO','PAGO_RECHAZADO','LISTA_ESPERA','ENCUESTA') NOT NULL,
  canal             ENUM('EMAIL','PUSH','WHATSAPP','SMS') NOT NULL,
  programado_para   DATETIME NOT NULL,             -- UTC
  estado            ENUM('PENDIENTE','ENVIADO','FALLIDO','CANCELADO') NOT NULL DEFAULT 'PENDIENTE',
  intentos          TINYINT UNSIGNED NOT NULL DEFAULT 0,
  enviado_at        DATETIME NULL,
  error             VARCHAR(500) NULL,
  CONSTRAINT fk_not_persona FOREIGN KEY (persona_id) REFERENCES personas(id),
  CONSTRAINT fk_not_cita    FOREIGN KEY (cita_id)    REFERENCES citas(id),
  INDEX idx_not_pendientes (estado, programado_para)
) ENGINE=InnoDB;

-- Enlaces firmados de un solo uso (confirmar / cancelar / encuesta)
CREATE TABLE cita_tokens (
  token      CHAR(43) PRIMARY KEY,
  cita_id    BIGINT UNSIGNED NOT NULL,
  accion     ENUM('CONFIRMAR','CANCELAR','ENCUESTA') NOT NULL,
  expira_en  DATETIME NOT NULL,
  usado_at   DATETIME NULL,
  CONSTRAINT fk_ctok_cita FOREIGN KEY (cita_id) REFERENCES citas(id),
  INDEX idx_ctok_cita (cita_id)
) ENGINE=InnoDB;

CREATE TABLE encuestas_satisfaccion (
  id             BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  cita_id        BIGINT UNSIGNED NOT NULL UNIQUE,
  puntuacion     TINYINT UNSIGNED NOT NULL,        -- 1 a 5 estrellas
  recomendaria   TINYINT UNSIGNED NULL,            -- NPS 0 a 10
  comentario     TEXT NULL,
  respondida_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_enc_cita FOREIGN KEY (cita_id) REFERENCES citas(id),
  CONSTRAINT chk_enc_puntuacion CHECK (puntuacion BETWEEN 1 AND 5),
  CONSTRAINT chk_enc_nps CHECK (recomendaria IS NULL OR recomendaria <= 10)
) ENGINE=InnoDB;

-- =====================================================================
-- 9. AUDITORÍA
-- =====================================================================
CREATE TABLE auditoria (
  id             BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  usuario_id     BIGINT UNSIGNED NULL,
  accion         ENUM('CREATE','UPDATE','DELETE','READ','LOGIN','LOGIN_FAIL','LOGOUT') NOT NULL,
  entidad        VARCHAR(50) NOT NULL,
  entidad_id     BIGINT UNSIGNED NULL,
  datos_antes    JSON NULL,
  datos_despues  JSON NULL,
  ip             VARCHAR(45) NULL,
  user_agent     VARCHAR(255) NULL,
  created_at     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_aud_usuario FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
  INDEX idx_aud_entidad (entidad, entidad_id),
  INDEX idx_aud_fecha (created_at)
) ENGINE=InnoDB;

-- =====================================================================
-- 10. VISTAS (datos derivados: se calculan, no se guardan)
-- =====================================================================
CREATE OR REPLACE VIEW v_precio_vigente AS
SELECT servicio_id, modalidad, precio
FROM servicio_precios
WHERE vigente_desde <= CURRENT_DATE
  AND (vigente_hasta IS NULL OR vigente_hasta >= CURRENT_DATE);

CREATE OR REPLACE VIEW v_tarifa_eleccion_vigente AS
SELECT fisioterapeuta_id, monto
FROM tarifas_eleccion_fisio
WHERE vigente_desde <= CURRENT_DATE
  AND (vigente_hasta IS NULL OR vigente_hasta >= CURRENT_DATE);

CREATE OR REPLACE VIEW v_plan_progreso AS
SELECT p.id AS plan_id,
       p.paciente_id,
       p.sesiones_prescritas,
       COUNT(c.id)                         AS sesiones_realizadas,
       CAST(p.sesiones_prescritas AS SIGNED) - COUNT(c.id) AS sesiones_restantes,
       MAX(c.inicio)                       AS ultima_sesion
FROM planes_tratamiento p
LEFT JOIN citas c ON c.plan_id = p.id AND c.estado = 'COMPLETADA'
GROUP BY p.id, p.paciente_id, p.sesiones_prescritas;

CREATE OR REPLACE VIEW v_paquete_saldo AS
SELECT pp.id AS paquete_paciente_id,
       pp.paciente_id,
       pp.sesiones_compradas,
       COUNT(pc.id)                          AS sesiones_usadas,
       CAST(pp.sesiones_compradas AS SIGNED) - COUNT(pc.id) AS sesiones_disponibles,
       pp.vence_en,
       pp.estado
FROM paquetes_paciente pp
LEFT JOIN paquete_consumos pc ON pc.paquete_paciente_id = pp.id
GROUP BY pp.id, pp.paciente_id, pp.sesiones_compradas, pp.vence_en, pp.estado;

CREATE OR REPLACE VIEW v_orden_saldo AS
SELECT o.id AS orden_id,
       o.numero,
       o.paciente_id,
       o.estado,
       COALESCE(d.total, 0)                         AS total,
       COALESCE(pg.pagado, 0)                       AS pagado,
       COALESCE(d.total, 0) - COALESCE(pg.pagado, 0) AS saldo
FROM ordenes o
LEFT JOIN (SELECT orden_id, SUM(cantidad * precio_unitario) AS total
           FROM orden_detalles GROUP BY orden_id) d  ON d.orden_id = o.id
LEFT JOIN (SELECT orden_id, SUM(monto) AS pagado
           FROM pagos WHERE estado = 'APROBADO' GROUP BY orden_id) pg ON pg.orden_id = o.id;

CREATE OR REPLACE VIEW v_paciente_inasistencias AS
SELECT paciente_id, COUNT(*) AS no_shows_90d
FROM citas
WHERE estado = 'NO_ASISTIO'
  AND inicio >= UTC_TIMESTAMP() - INTERVAL 90 DAY
GROUP BY paciente_id;

CREATE OR REPLACE VIEW v_agenda AS
SELECT c.id, c.codigo_reserva, c.inicio, c.fin, c.bloqueo_inicio, c.bloqueo_fin,
       c.estado, e.color, c.modalidad, c.consultorio_id, c.fisio_elegido, c.canal_reserva,
       c.fisioterapeuta_id, CONCAT(pf.nombres, ' ', pf.apellidos) AS fisioterapeuta,
       c.paciente_id,       CONCAT(pp.nombres, ' ', pp.apellidos) AS paciente,
       s.nombre AS servicio
FROM citas c
JOIN estados_cita    e  ON e.codigo = c.estado
JOIN fisioterapeutas f  ON f.id = c.fisioterapeuta_id
JOIN personas        pf ON pf.id = f.persona_id
JOIN pacientes       pa ON pa.id = c.paciente_id
JOIN personas        pp ON pp.id = pa.persona_id
JOIN servicios       s  ON s.id = c.servicio_id;
