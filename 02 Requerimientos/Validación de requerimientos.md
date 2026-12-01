---
tags: [requerimientos, validacion, rubrica]
version: 0.2
---

# Validación de requerimientos

Volver a [[00 Inicio]] · [[Requerimientos funcionales]] · [[Requerimientos no funcionales]] · [[Reglas de negocio]]

Cada requerimiento se revisó con cinco criterios (Sommerville; ISO/IEC/IEEE 29148):

| Criterio | Pregunta |
|---|---|
| **Claridad** | ¿Tiene una sola interpretación? ¿Evita palabras vagas ("rápido", "fácil", "etc.")? |
| **Consistencia** | ¿Contradice a otro RF, RNF o regla de negocio? |
| **Completitud** | ¿Dice quién, qué, con qué datos y qué pasa en el caso de error? |
| **Realismo** | ¿Es alcanzable con el equipo, el tiempo y la tecnología (Flutter + Laravel + SQLite)? |
| **Verificabilidad** | ¿Se puede escribir una prueba que diga sí o no? |

Leyenda: ✅ cumple · ⚠️ cumple con observación · ❌ no cumplía (corregido en v0.2)

## Matriz de validación
| ID | Claridad | Consistencia | Completitud | Realismo | Verificable | Observación / corrección |
|---|---|---|---|---|---|---|
| RF-01 | ✅ | ✅ | ✅ | ✅ | ✅ | — |
| RF-05 | ❌→✅ | ✅ | ✅ | ✅ | ❌→✅ | v0.1 decía "búsqueda rápida". Se fijó: **resultados en < 1 s** |
| RF-07 | ⚠️ | ✅ | ⚠️ | ✅ | ⚠️ | "Historial" es amplio. Se precisa: citas, planes, sesiones, notas y pagos; recepción sin datos clínicos |
| RF-13 | ✅ | ❌→✅ | ❌→✅ | ✅ | ✅ | No indicaba el lugar según modalidad. Se alineó con RN-05 (consultorio / dirección / centro hospitalario) |
| RF-14 | ✅ | ✅ | ✅ | ⚠️ | ✅ | Riesgo de concurrencia → se exige transacción con bloqueo (RNF-10) |
| RF-16 / RF-52 | ⚠️ | ⚠️ | ✅ | ✅ | ✅ | Se solapaban. RF-52 **refina** a RF-16 (franjas de 15 min, arrastrar para reprogramar) |
| RF-20 | ✅ | ✅ | ❌→✅ | ✅ | ✅ | Faltaba qué pasa si una ocurrencia choca: se informan las que fallan y se crean las demás |
| RF-23 | ✅ | ✅ | ✅ | ✅ | ✅ | — |
| RF-29 | ✅ | ✅ | ✅ | ❌→✅ | ✅ | v0.1 incluía WhatsApp en el MVP. Se movió a fase posterior (requiere API de pago de Meta) |
| RF-36 | ✅ | ✅ | ✅ | ✅ | ✅ | — |
| RF-39 | ✅ | ❌→✅ | ✅ | ✅ | ✅ | v0.1: "solicitud sujeta a aprobación". Contradecía el nuevo objetivo de autoservicio → **reserva directa** |
| RF-41 | ✅ | ✅ | ✅ | ✅ | ✅ | Monto del recargo definido por tarifa vigente (RF-49) |
| RF-42 | ✅ | ✅ | ✅ | ✅ | ✅ | Enumera todas las reglas que filtran horarios |
| RF-44 | ❌→✅ | ✅ | ✅ | ✅ | ✅ | "Asignación justa" era vago. Se fijó: **menor nº de citas ese día**, desempate por id |
| RF-46 | ✅ | ✅ | ✅ | ✅ | ✅ | Retención de 10 min configurable; tarjetas de prueba documentadas |
| RF-47 | ✅ | ✅ | ✅ | ✅ | ✅ | — |
| RF-50 | ✅ | ⚠️ | ✅ | ✅ | ✅ | Depende de la política de cancelación (RN-06/RN-21): **a confirmar con la clínica** |
| RF-53 | ✅ | ✅ | ❌→✅ | ✅ | ✅ | Faltaba qué hacer con las citas ya agendadas al cambiar un horario: se listan para reprogramarlas |
| RF-55 | ✅ | ✅ | ✅ | ✅ | ✅ | Se verifica con Policies de Laravel (pruebas por rol) |
| RF-61 | ✅ | ✅ | ✅ | ✅ | ✅ | Versión y fecha del consentimiento quedan guardadas |
| RNF-01 | ❌→✅ | ✅ | ✅ | ✅ | ❌→✅ | v0.1 decía "rápido". Se fijó: **p95 < 1 s con 10 usuarios y 50,000 citas** |
| RNF-03 | ✅ | ✅ | ✅ | ⚠️ | ✅ | 99 % depende del hosting; aceptable en un VPS con monitoreo |
| RNF-11 | ✅ | ✅ | ✅ | ✅ | ✅ | Se mide con una prueba de usabilidad cronometrada |
| RNF-17 | ✅ | ✅ | ✅ | ✅ | ✅ | Guatemala sin horario de verano (UTC−6) |
| RN-08 | ✅ | ✅ | ⚠️ | ✅ | ✅ | La acción ante 3 no-shows (¿prepago obligatorio?) la decide la clínica |
| RN-16 | ✅ | ⚠️ | ✅ | ✅ | ✅ | ¿Recargo en las sesiones de un plan? Se decidió **no** cobrarlo; validar con la clínica |

## Resumen de correcciones (v0.1 → v0.2)
| Tipo de defecto | Cantidad | Ejemplos |
|---|---|---|
| Ambigüedad (palabras vagas) | 3 | RF-05, RF-44, RNF-01 |
| Inconsistencia con otra regla | 2 | RF-13 ↔ RN-05, RF-39 ↔ objetivo de autoservicio |
| Incompletitud (falta el caso de error) | 2 | RF-20, RF-53 |
| Irrealismo para el MVP | 1 | RF-29 (WhatsApp) |
| Solapamiento | 1 | RF-16 / RF-52 |
| **Total corregidos** | **9** | |
| Pendientes de validar con la clínica | 3 | RF-50, RN-08, RN-16 |

## Técnicas de validación que se usarán
1. **Revisión entre pares:** cada integrante revisa los RF de un módulo que no escribió (checklist de los 5 criterios).
2. **Prototipo navegable:** los bocetos de [[Pantallas]] se muestran a la clínica para validar los flujos de reserva y del calendario.
3. **Casos de prueba de aceptación:** cada RF prioridad **M** tiene al menos un caso "dado / cuando / entonces" antes de programarse.
4. **Validación con el cliente:** entrevista con las [[Preguntas abiertas]]; los pendientes de esta matriz se cierran ahí.

### Ejemplo de caso de aceptación (RF-41 + RN-16)
> **Dado** que la Lic. Ana tiene un recargo vigente de Q50 y el servicio cuesta Q250,
> **cuando** el paciente elige a la Lic. Ana y confirma,
> **entonces** la orden tiene dos líneas (Q250 sesión + Q50 recargo), total Q300, y la cita queda con `fisio_elegido = 1`.
