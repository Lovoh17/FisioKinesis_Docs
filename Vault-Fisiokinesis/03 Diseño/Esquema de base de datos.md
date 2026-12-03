---
tags: [diseño, base-de-datos, mysql, sql]
motor: SQLite 3.51 (PHP) · compatible MySQL 8
version: 0.2
---

# Esquema de base de datos (v0.2)

Volver a [[00 Inicio]] · Diagrama: [[Modelo de datos]] · Por qué cambió: [[Análisis crítico del modelo v0.1]]

> [!success] Motor actual: SQLite — migraciones ejecutadas
> La fuente de verdad son las **migraciones de Laravel** en `Backend/database/migrations/2026_12_01_1000*` (una por dominio). Se ejecutaron con `php artisan migrate:fresh --seed` sobre `Backend/database/database.sqlite` y se verificaron: las citas válidas se guardan y **11 de 11** intentos inválidos son rechazados por la BD (CHECK, FK compuesta, UNIQUE generado).
>
> **Cómo se resolvió lo que SQLite no tiene:**
> | Necesidad | Solución |
> |---|---|
> | `CHECK` agregado después de crear la tabla | Helper `App\Support\Database\Sql::check()` → triggers `BEFORE INSERT/UPDATE` con `RAISE(ABORT)` en SQLite; `ALTER TABLE … ADD CONSTRAINT CHECK` en MySQL |
> | `ENUM` | Laravel lo crea como texto + `CHECK (col IN (...))` |
> | Columnas generadas | `storedAs()` con expresión por motor (`datetime(inicio, '-30 minutes')` en SQLite) |
> | `SELECT … FOR UPDATE` | Transacciones `IMMEDIATE` (candado de escritura) — ver [[Arquitectura#Concurrencia al agendar]] |
> | `DECIMAL` exacto | SQLite guarda REAL: se usa el cast `decimal:2` en Eloquent y `ROUND(…, 2)` en las vistas |
> | `FULLTEXT` | Búsqueda con `LIKE` (suficiente para el volumen de una clínica) |
>
> Los archivos de **`Backend/database/sql/`** quedan como referencia en dialecto MySQL:
> - `schema.sql`: **61 tablas + 7 vistas** (MySQL 8.0.16+, InnoDB, utf8mb4, fechas en UTC)
> - `seed.sql`: catálogos, estados y transiciones, modalidades, precios **de ejemplo**, feriados y configuración
> - `consultas_disponibilidad.sql`: traslapes, horario laboral con descansos, feriados y asignación automática
>
> `seed.sql` sí se usa tal cual: lo carga `CatalogosSeeder` en SQLite.

## Mapa del esquema
| # | Dominio | Tablas |
|---|---|---|
| 1 | Personas y seguridad | `tipos_documento`, `personas`, `persona_contactos`, `roles`, `usuarios`, `usuario_rol`, `dispositivos_push` |
| 1b | Geografía | `departamentos`, `municipios`, `direcciones` |
| 2 | Catálogos | `especialidades`, `consultorios`, `modalidades`, `servicios`, `servicio_modalidad`, `servicio_precios`, `tecnicas`, `centros_hospitalarios`, `metodos_pago`, `estados_cita`, `transiciones_estado_cita`, `motivos_cancelacion`, `tipos_ausencia`, `configuracion`, `feriados`, `horarios_clinica` |
| 3 | Personal y disponibilidad | `fisioterapeutas`, `fisioterapeuta_especialidad`, `fisioterapeuta_servicio`, `tarifas_eleccion_fisio`, `horarios_laborales`, `descansos`, `fisioterapeuta_ausencias`, `consultorio_bloqueos` |
| 4 | Pacientes | `pacientes`, `contactos_emergencia`, `paciente_condiciones`, `archivos_paciente`, `consentimientos` |
| 5 | Agenda | `planes_tratamiento`, `citas`, `cita_cancelaciones`, `cita_asistencias`, `cita_historial`, `lista_espera` |
| 6 | Registro clínico | `notas_evolucion`, `nota_tecnica`, `notas_adendum`, `ejercicios`, `nota_ejercicios` |
| 7 | Finanzas | `paquetes`, `paquetes_paciente`, `paquete_consumos`, `ordenes`, `orden_detalles`, `pagos`, `transacciones_simuladas` |
| 8 | Notificaciones | `notificaciones`, `cita_tokens`, `encuestas_satisfaccion` |
| 9 | Auditoría | `auditoria` |
| — | Laravel (por sus migraciones) | `personal_access_tokens`, `password_reset_tokens`, `cache`, `jobs`, `failed_jobs` |

### Vistas (datos derivados)
| Vista | Reemplaza a | Devuelve |
|---|---|---|
| `v_precio_vigente` | `servicios.precio` | Precio actual por servicio y modalidad |
| `v_tarifa_eleccion_vigente` | — | Recargo actual por elegir a cada fisio |
| `v_plan_progreso` | `planes.sesiones_realizadas` | Realizadas, restantes, última sesión |
| `v_paquete_saldo` | `paquetes.sesiones_usadas` | Usadas y disponibles por compra |
| `v_orden_saldo` | totales guardados | Total, pagado y saldo por orden |
| `v_paciente_inasistencias` | `pacientes.alerta_inasistencia` | No-shows de los últimos 90 días |
| `v_agenda` | — | Cita + nombres + color para el calendario |

## Decisiones clave del DDL
1. **Supertipo `personas`**: los datos personales se escriben una sola vez; `usuarios`, `pacientes` y `fisioterapeutas` la referencian 1:1.
2. **Claves naturales en catálogos** (`estados_cita.codigo`, `modalidades.codigo`, `metodos_pago.codigo`, `roles.codigo`): FK legibles y `CHECK` sobre el código.
3. **`CHECK` de lugar según modalidad** (RN-05) en `citas`:
   ```sql
   CONSTRAINT chk_cita_lugar CHECK (
        (modalidad = 'CLINICA'   AND consultorio_id IS NOT NULL AND direccion_id IS NULL     AND centro_hospitalario_id IS NULL)
     OR (modalidad = 'DOMICILIO' AND consultorio_id IS NULL     AND direccion_id IS NOT NULL AND centro_hospitalario_id IS NULL)
     OR (modalidad = 'HOSPITAL'  AND consultorio_id IS NULL     AND direccion_id IS NULL     AND centro_hospitalario_id IS NOT NULL)
   )
   ```
4. **FK compuesta `citas (servicio_id, modalidad) → servicio_modalidad`**: la BD impide agendar un servicio en una modalidad que no ofrece.
5. **Columnas generadas `bloqueo_inicio/fin`** (inicio − buffer, fin + buffer), indexadas para la consulta de traslapes.
6. **Retención de horario**: `estado = 'PENDIENTE_PAGO'` exige `reserva_expira_en` (CHECK). Mientras no expire, ocupa la agenda.
7. **Un solo contacto principal por tipo**: columna generada `principal_unico` + `UNIQUE` (truco: varios `NULL` no chocan).
8. **Sin `ON DELETE CASCADE`** en columnas usadas por `CHECK` o columnas generadas (MySQL lo prohíbe; se respeta para poder migrar); el borrado es lógico.
9. **Pago simulado sin datos sensibles**: `transacciones_simuladas` guarda marca, últimos 4 dígitos y código de respuesta. **Nunca** el número completo ni el CVV (`CHECK ultimos4 REGEXP '^[0-9]{4}$'`).
10. **`orden_detalles` con `CHECK` por concepto** y `UNIQUE (cita_id, concepto)`: no se cobra dos veces la misma sesión ni el mismo recargo.

## Consulta de disponibilidad (resumen)
Para aceptar un horario deben pasar **todas** las validaciones (archivo `consultas_disponibilidad.sql`):

| # | Validación | Tabla |
|---|---|---|
| 1 | No choca con otra cita del fisio (con buffers) | `citas` + `estados_cita.ocupa_agenda` |
| 2 | No choca con otra cita del consultorio | `citas` |
| 3 | No choca con otra cita del paciente | `citas` |
| 4 | El fisio no tiene ausencia aprobada | `fisioterapeuta_ausencias` |
| 5 | El consultorio no está bloqueado | `consultorio_bloqueos` |
| 6 | Cae dentro de un bloque laboral vigente **y fuera de sus descansos** | `horarios_laborales` + `descansos` |
| 7 | No es feriado con cierre | `feriados` |
| 8 | Dentro del horario de la clínica y de la ventana de reserva | `horarios_clinica`, `configuracion` |

Las citas en `PENDIENTE_PAGO` cuentan solo si `reserva_expira_en > UTC_TIMESTAMP()`. Todo se ejecuta en la transacción con `lockForUpdate()` descrita en [[Arquitectura#Concurrencia al agendar]].
