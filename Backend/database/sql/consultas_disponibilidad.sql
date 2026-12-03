-- =====================================================================
-- FisioAgenda · Consultas de referencia v0.2 (disponibilidad y traslapes)
-- Se ejecutan dentro de la transacción con SELECT ... FOR UPDATE
-- (ver Vault: 03 Diseño/Arquitectura → Concurrencia al agendar).
-- Parámetros:
--   :fisio, :cons, :pac           ids de recursos
--   :ini, :fin                    nuevo intervalo (UTC)
--   :bini, :bfin                  nuevo intervalo con buffer (UTC)
--   :excluir                      id de la cita que se mueve (0 si es nueva)
-- =====================================================================

-- Estados que ocupan agenda. PENDIENTE_PAGO solo cuenta mientras no expire.
-- 1) Choque con el fisioterapeuta (con buffers)
SELECT c.id
FROM citas c
JOIN estados_cita e ON e.codigo = c.estado AND e.ocupa_agenda = TRUE
WHERE c.fisioterapeuta_id = :fisio
  AND c.id <> :excluir
  AND (c.estado <> 'PENDIENTE_PAGO' OR c.reserva_expira_en > UTC_TIMESTAMP())
  AND c.bloqueo_inicio < :bfin AND :bini < c.bloqueo_fin
LIMIT 1;

-- 2) Choque con el consultorio (solo CLINICA)
SELECT c.id
FROM citas c
JOIN estados_cita e ON e.codigo = c.estado AND e.ocupa_agenda = TRUE
WHERE c.consultorio_id = :cons
  AND c.id <> :excluir
  AND (c.estado <> 'PENDIENTE_PAGO' OR c.reserva_expira_en > UTC_TIMESTAMP())
  AND c.inicio < :fin AND :ini < c.fin
LIMIT 1;

-- 3) Choque con el paciente
SELECT c.id
FROM citas c
JOIN estados_cita e ON e.codigo = c.estado AND e.ocupa_agenda = TRUE
WHERE c.paciente_id = :pac
  AND c.id <> :excluir
  AND (c.estado <> 'PENDIENTE_PAGO' OR c.reserva_expira_en > UTC_TIMESTAMP())
  AND c.inicio < :fin AND :ini < c.fin
LIMIT 1;

-- 4) Ausencias aprobadas del fisioterapeuta
SELECT id FROM fisioterapeuta_ausencias
WHERE fisioterapeuta_id = :fisio AND estado = 'APROBADA'
  AND inicio < :bfin AND :bini < fin
LIMIT 1;

-- 5) Bloqueos del consultorio
SELECT id FROM consultorio_bloqueos
WHERE consultorio_id = :cons
  AND inicio < :fin AND :ini < fin
LIMIT 1;

-- 6) Horario laboral vigente y descansos (parámetros en HORA LOCAL):
--    :fecha_local, :dia_semana (1-7), :h_ini_local, :h_fin_local (con buffer)
--    Debe existir un bloque que contenga el intervalo...
SELECT hl.id
FROM horarios_laborales hl
WHERE hl.fisioterapeuta_id = :fisio
  AND hl.dia_semana = :dia_semana
  AND hl.vigente_desde <= :fecha_local
  AND (hl.vigente_hasta IS NULL OR hl.vigente_hasta >= :fecha_local)
  AND hl.hora_inicio <= :h_ini_local
  AND hl.hora_fin    >= :h_fin_local
  -- ...y que no choque con ninguno de sus descansos
  AND NOT EXISTS (
    SELECT 1 FROM descansos d
    WHERE d.horario_laboral_id = hl.id
      AND d.hora_inicio < :h_fin_local AND :h_ini_local < d.hora_fin
  )
LIMIT 1;

-- 7) Feriado que cierra la clínica
SELECT fecha FROM feriados WHERE fecha = :fecha_local AND cierra_clinica = TRUE;

-- 8) Asignación automática (RN-16): fisio con MENOR carga ese día entre los que
--    ofrecen el servicio y están libres (el filtro de libres lo hace el servicio).
SELECT fs.fisioterapeuta_id, COUNT(c.id) AS citas_dia
FROM fisioterapeuta_servicio fs
JOIN fisioterapeutas f ON f.id = fs.fisioterapeuta_id AND f.activo = TRUE AND f.acepta_reserva_online = TRUE
LEFT JOIN citas c ON c.fisioterapeuta_id = fs.fisioterapeuta_id
                 AND c.estado IN ('PENDIENTE_PAGO','PROGRAMADA','CONFIRMADA','EN_CURSO','COMPLETADA')
                 AND c.inicio >= :dia_ini_utc AND c.inicio < :dia_fin_utc
WHERE fs.servicio_id = :servicio
GROUP BY fs.fisioterapeuta_id
ORDER BY citas_dia ASC, fs.fisioterapeuta_id ASC;
