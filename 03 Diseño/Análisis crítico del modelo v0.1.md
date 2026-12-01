---
tags: [diseño, base-de-datos, normalizacion, analisis]
fecha: 2026-11-30
---

# Análisis crítico del modelo de datos v0.1

Volver a [[00 Inicio]] · Resultado: [[Modelo de datos]] (v0.2) · DDL: [[Esquema de base de datos]]

El primer borrador funcionaba, pero al revisarlo contra las formas normales (1FN, 2FN, 3FN y FNBC) y contra los requerimientos nuevos (portal de reservas, pago en línea simulado, recargo por elegir fisioterapeuta, descansos) aparecieron **16 problemas**. Aquí se documenta cada uno, por qué es un problema y cómo se corrige en la v0.2.

## Criterios usados
| Forma normal | Regla | Pregunta que nos hicimos |
|---|---|---|
| **1FN** | Valores atómicos, sin grupos repetidos | ¿Hay columnas con listas o "teléfono1, teléfono2"? |
| **2FN** | 1FN + todo atributo depende de la clave **completa** | En las claves compuestas, ¿algo depende solo de una parte? |
| **3FN** | 2FN + sin dependencias **transitivas** (A → B → C) | ¿Hay columnas que se deducen de otra columna que no es la clave? |
| **FNBC** | Todo determinante es clave candidata | ¿Algún atributo que no es clave determina a otro? |
| **Redundancia derivada** | No guardar lo que se puede calcular (o justificarlo) | ¿Ese contador se puede desincronizar? |

## Hallazgos

### A. Violaciones de formas normales
| # | Tabla v0.1 | Problema | Forma violada | Corrección v0.2 |
|---|---|---|---|---|
| A1 | `servicios.modalidades` | Columna `SET('CLINICA','DOMICILIO','HOSPITAL')`: es una **lista** dentro de una celda | 1FN | Tabla puente `servicio_modalidad (servicio_id, modalidad)` |
| A2 | `antecedentes` (`alergias`, `cirugias`, `medicamentos` como TEXT) | Varias alergias o cirugías en un mismo texto: no se pueden consultar ni contar | 1FN | `paciente_condiciones (paciente_id, tipo, descripcion, fecha)`: una fila por condición |
| A3 | `pacientes.contacto_emergencia_nombre/telefono` | Grupo repetido incrustado; solo cabe un contacto | 1FN | Tabla `contactos_emergencia` (0..n por paciente) |
| A4 | `notas_evolucion.plan_id`, `notas_evolucion.fisioterapeuta_id` | `nota → cita → plan` y `nota → cita → fisioterapeuta`: **dependencia transitiva**. Si se corrige la cita, la nota queda inconsistente | 3FN | Se eliminan; se obtienen por `JOIN` con `citas` |
| A5 | `historial_citas.estado_anterior/estado_nuevo` como `VARCHAR` libre | Sin integridad referencial: se puede escribir "COMPLETDA" | Integridad | FK al catálogo `estados_cita(codigo)` |
| A6 | `citas.direccion_atencion` (texto libre en cada cita) | La misma dirección se repite en 10 citas de domicilio; si cambia, hay que corregir 10 filas (**anomalía de actualización**) | 3FN / redundancia | `direcciones` por persona y `citas.direccion_id`; hospitales en el catálogo `centros_hospitalarios` |
| A7 | `ausencias` con `fisioterapeuta_id` **o** `consultorio_id` (uno nulo) | Tabla "polimórfica": mezcla dos entidades distintas con un `CHECK` raro | Diseño / FNBC | Se separa en `fisioterapeuta_ausencias` y `consultorio_bloqueos` |

### B. Datos derivados guardados (redundancia controlable)
| # | Columna v0.1 | Riesgo | Corrección v0.2 |
|---|---|---|---|
| B1 | `planes_tratamiento.sesiones_realizadas` | Contador que se desincroniza si una cita se "des-completa" o se borra | Vista `v_plan_progreso` = `COUNT(citas COMPLETADA)` |
| B2 | `paquetes.sesiones_usadas` | Igual que B1 | Tabla `paquete_consumos (paquete_paciente_id, cita_id UNIQUE)` + vista `v_paquete_saldo` |
| B3 | `pacientes.alerta_inasistencia` | Bandera deducible de las citas `NO_ASISTIO` | Vista `v_paciente_inasistencias` (últimos 90 días) |
| B4 | Totales de pago (implícitos en v0.1) | Guardar el total junto a sus líneas duplica información | `ordenes` sin columna total; vista `v_orden_saldo` suma `orden_detalles` y `pagos` |

> **Excepción justificada (snapshot histórico):** `orden_detalles.precio_unitario` y `citas.buffer_antes_min/despues_min` **sí** se guardan. No son redundantes: representan el precio o el buffer **vigente cuando ocurrió la transacción**. Si mañana sube el precio, la factura de ayer no debe cambiar. No hay dependencia transitiva porque `servicio → precio` cambia con el tiempo.

### C. Modelado de entidades
| # | Problema v0.1 | Por qué importa | Corrección v0.2 |
|---|---|---|---|
| C1 | `usuarios` y `pacientes` repiten nombres, apellidos y teléfono | Un paciente con cuenta en el portal tendría sus datos **dos veces** | Supertipo **`personas`**; `usuarios`, `pacientes` y `fisioterapeutas` la referencian (generalización/especialización) |
| C2 | `usuarios.rol_id` (un solo rol) | El dueño de la clínica suele ser fisioterapeuta **y** administrador | Relación N:M `usuario_rol` |
| C3 | `horarios_laborales` sin descansos ni vigencia | No se puede representar "8:00–17:00 con almuerzo de 12:00 a 13:00", ni cambiar el horario desde una fecha | `horarios_laborales` con `vigente_desde/hasta` + tabla `descansos` + `feriados` |
| C4 | Precio único en `servicios.precio` | No hay historial y no se distingue precio en clínica vs. domicilio | `servicio_precios (servicio, modalidad, precio, vigente_desde, vigente_hasta)` |
| C5 | Sin forma de cobrar por **elegir un fisioterapeuta específico** | Requerimiento nuevo | `tarifas_eleccion_fisio (fisioterapeuta, monto, vigencia)` + línea `RECARGO_ELECCION_FISIO` en la orden |
| C6 | `pagos` con `cita_id` **o** `paquete_id` sueltos; sin "lo que se debe" | No se puede saber el saldo ni cobrar varias cosas juntas; no hay dónde simular el pago en línea | Modelo **orden → detalles → pagos → transacciones simuladas** |
| C7 | Campos de cancelación y asistencia en `citas` (casi siempre `NULL`) | Atributos que solo aplican a ciertos estados: muchas columnas nulas | Tablas 1:1 `cita_cancelaciones` y `cita_asistencias` |
| C8 | Paquete = producto **y** compra en la misma tabla | No hay catálogo de paquetes para vender en el portal | `paquetes` (catálogo) + `paquetes_paciente` (compra) |
| C9 | Buffers de traslado en `configuracion` (clave/valor) | Son atributos de la modalidad, no configuración suelta | Columna `buffer_min` en el catálogo `modalidades` |

### D. Lo que se mantuvo a propósito
- **ENUM** para conjuntos pequeños, estables y controlados por el código (`sexo`, tipo de teléfono, `canal_reserva`). Para valores que la clínica podría querer cambiar (estados, métodos de pago, motivos de cancelación, tipos de ausencia) se usan **tablas catálogo**.
- **Claves naturales** (`codigo VARCHAR`) en catálogos pequeños (`estados_cita`, `modalidades`, `metodos_pago`). Así la FK es legible (`estado = 'CONFIRMADA'`) y permite `CHECK` sobre el código.
- **Columnas generadas** `bloqueo_inicio/fin`: son derivadas, pero el motor las calcula siempre (no se pueden desincronizar) y permiten indexar la consulta de traslapes.

## Resultado
| | v0.1 | v0.2 |
|---|---|---|
| Tablas | 26 | 61 (+ 7 vistas) |
| Violaciones de 1FN | 3 | 0 |
| Dependencias transitivas | 2 | 0 |
| Contadores derivados guardados | 3 | 0 (vistas) |
| Tablas polimórficas | 2 | 1 justificada (`orden_detalles`, con `CHECK` por concepto) |
| Soporta portal, pago simulado, recargo y descansos | ❌ | ✅ |

El modelo v0.2 cumple **3FN** en todas sus tablas y **FNBC** en todas menos los snapshots históricos explicados arriba. Diagrama en [[Modelo de datos]].
