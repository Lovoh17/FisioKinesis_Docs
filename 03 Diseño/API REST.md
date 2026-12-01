---
tags: [diseño, api]
version: 0.2
---

# API REST

Volver a [[00 Inicio]] · Arquitectura: [[Arquitectura]] · Permisos: [[Actores y roles#Matriz de permisos (RBAC)]]

> [!success] Implementado el 01/12/2026 — 57 endpoints, 75 pruebas en verde
> Código en `Backend/` (Laravel 13 + SQLite). Detalle de las pruebas en [[Pruebas automatizadas]].
>
> | Módulo | Endpoints implementados | Roles |
> |---|---|---|
> | M01 Auth | `POST /auth/login` · `/auth/registro` · `/auth/refresh` · `/auth/logout` · `GET /me` | público / autenticado |
> | M02 Usuarios | `GET/POST /usuarios` · `PATCH /usuarios/{id}` | ADMIN |
> | M12 Catálogos | `GET /catalogos` · `POST /servicios/{id}/precios` · `GET/POST/DELETE /feriados` | todos / ADMIN |
> | M05 Personal | `GET /fisioterapeutas[/{id}]` · `GET/PUT /fisioterapeutas/{id}/horarios` · `POST /fisioterapeutas/{id}/tarifas-eleccion` · `GET/POST /ausencias` · `POST /ausencias/{id}/aprobar\|rechazar` | clínica |
> | M06 Pacientes | `GET/POST /pacientes` · `GET /pacientes/{id}` · `POST /pacientes/{id}/condiciones` | clínica (lo clínico: ADMIN y fisio tratante) |
> | M04 Agenda | `GET /disponibilidad` · `GET /calendario` · `GET/POST /citas` · `GET /citas/{id}` · `POST /citas/{id}/confirmar\|check-in\|no-show\|cancelar\|reprogramar` | clínica |
> | M07 Atención | `POST /citas/{id}/iniciar\|finalizar` · `GET/PUT /citas/{id}/nota` · `POST /citas/{id}/nota/adendum` · `POST /pacientes/{id}/planes` · `GET /planes/{id}` · `POST /planes/{id}/cerrar` | FISIO (lectura ADMIN) |
> | M08 Caja | `GET /ordenes[/{id}]` · `POST /ordenes/{id}/pagos` | ADMIN, RECEPCION |
> | M03 Dashboard | `GET /dashboard/resumen?fecha=&fisioterapeutaId=` | clínica (fisio: solo lo suyo, sin finanzas) |
> | M09/M10 Portal | `GET /portal/servicios\|fisioterapeutas\|disponibilidad\|citas\|ordenes` · `POST /portal/reservas` · `POST /portal/ordenes/{id}/pagar` · `POST /portal/citas/{id}/cancelar\|reprogramar` | PACIENTE |
>
> **Diferencias con el diseño de abajo:** los cobros en caja usan `POST /ordenes/{id}/pagos` (no `/pagos`); los planes se leen en `GET /planes/{id}` (incluye la serie de EVA); el dashboard es una sola llamada `GET /dashboard/resumen`; la confirmación por enlace es la página web `/c/{token}` (fuera de `/api`); los paquetes y los adjuntos **aún no están implementados**. Ver la sección "Agregado el 01/12/2026" al final.


## Convenciones
- Base: `https://<host>/api/v1`
- JSON en `camelCase`; fechas en **ISO-8601 UTC** (`2026-12-01T16:00:00Z`).
- Auth: `Authorization: Bearer <accessToken>`.
- Paginación: `?page=1&pageSize=20` → respuesta `{ data: [...], meta: { page, pageSize, total } }`.
- Filtros por query string: `?desde=&hasta=&fisioterapeutaId=&estado=`.

### Formato de error
```json
{
  "error": {
    "code": "CITA_TRASLAPE",
    "message": "El fisioterapeuta ya tiene una cita en ese horario.",
    "details": { "recurso": "FISIOTERAPEUTA", "citaId": 812 }
  }
}
```
| HTTP | Uso |
|---|---|
| 400 | Validación (`VALIDACION`) |
| 401 | Token ausente o vencido |
| 403 | Sin permiso para la acción |
| 404 | No existe |
| 402 | Pago simulado rechazado (`PAGO_RECHAZADO`, con `codigoRespuesta`) |
| 409 | Conflicto: traslape (`CITA_TRASLAPE`), versión desactualizada (`VERSION_CONFLICTO`), transición de estado inválida (`TRANSICION_INVALIDA`), retención vencida (`RESERVA_EXPIRADA`) |
| 422 | Regla de negocio (`FUERA_DE_HORARIO`, `FISIO_NO_DOMICILIO`, …) |

## Endpoints

### Auth
| Método | Ruta | Descripción | Roles |
|---|---|---|---|
| POST | `/auth/login` | Login → tokens + usuario | público |
| POST | `/auth/refresh` | Rota el refresh token | público |
| POST | `/auth/logout` | Revoca el refresh token | autenticado |
| POST | `/auth/forgot-password` | Envía enlace de recuperación | público |
| POST | `/auth/reset-password` | Cambia la contraseña con el token | público |
| GET | `/me` | Perfil del usuario actual | autenticado |

### Usuarios y catálogos
| Método | Ruta | Roles |
|---|---|---|
| GET/POST | `/usuarios` | ADMIN |
| GET/PATCH | `/usuarios/{id}` | ADMIN |
| GET/POST | `/servicios` · `/consultorios` · `/especialidades` · `/tecnicas` · `/ejercicios` · `/centros-hospitalarios` | GET: todos · POST: ADMIN |
| GET/POST | `/servicios/{id}/precios` | Precio por modalidad con vigencia · ADMIN |
| PATCH | `/servicios/{id}` (etc.) | ADMIN |
| GET/PATCH | `/configuracion` | ADMIN |

### Fisioterapeutas y disponibilidad
| Método | Ruta | Descripción | Roles |
|---|---|---|---|
| GET | `/fisioterapeutas` | `?especialidadId=&domicilio=true` | todos |
| POST/PATCH | `/fisioterapeutas[/{id}]` | | ADMIN |
| GET/PUT | `/fisioterapeutas/{id}/horarios` | Reemplaza el horario semanal (bloques + descansos) con nueva `vigenteDesde`; responde las citas futuras afectadas | ADMIN, RECEPCION |
| GET/POST | `/fisioterapeutas/{id}/tarifas-eleccion` | Recargo por elegirlo, con vigencia | ADMIN |
| GET/POST/DELETE | `/feriados` · `/horarios-clinica` | | ADMIN |
| POST | `/ausencias/{id}/aprobar` · `/rechazar` | | ADMIN |
| GET/POST | `/ausencias` | | ADMIN, RECEPCION |
| DELETE | `/ausencias/{id}` | | ADMIN, RECEPCION |
| GET | `/disponibilidad` | Horarios libres (RF-15). Ver abajo | ADMIN, RECEPCION |

### Pacientes
| Método | Ruta | Descripción | Roles |
|---|---|---|---|
| GET | `/pacientes?q=` | Búsqueda por nombre, teléfono o documento | ADMIN, RECEPCION, FISIO |
| POST | `/pacientes` | | ADMIN, RECEPCION |
| GET/PATCH | `/pacientes/{id}` | | ADMIN, RECEPCION, FISIO (lectura) |
| GET/PUT | `/pacientes/{id}/antecedentes` | Datos clínicos (se audita la lectura) | ADMIN, FISIO |
| GET | `/pacientes/{id}/historial` | Citas, planes, pagos (sin clínicos para RECEPCION) | ADMIN, RECEPCION, FISIO |
| GET/POST | `/pacientes/{id}/archivos` | multipart, ≤ 10 MB | FISIO |

### Citas
| Método | Ruta | Descripción | Roles |
|---|---|---|---|
| GET | `/citas?desde=&hasta=&fisioterapeutaId=&consultorioId=&estado=` | Agenda | todos (FISIO: solo las suyas) |
| POST | `/citas` | Crear (valida RN-01 a RN-05) | ADMIN, RECEPCION |
| POST | `/citas/recurrentes` | Crear una serie (RF-20); devuelve las creadas y las fallidas | ADMIN, RECEPCION |
| GET | `/citas/{id}` | Detalle + historial | todos (según rol) |
| PATCH | `/citas/{id}` | Editar notas/servicio (requiere `version`) | ADMIN, RECEPCION |
| POST | `/citas/{id}/reprogramar` | `{ inicio, fisioterapeutaId?, consultorioId? }` | ADMIN, RECEPCION |
| POST | `/citas/{id}/cancelar` | `{ motivo, canceladoPor }` | ADMIN, RECEPCION |
| POST | `/citas/{id}/confirmar` | | ADMIN, RECEPCION |
| POST | `/citas/{id}/check-in` | | ADMIN, RECEPCION, FISIO |
| POST | `/citas/{id}/iniciar` | → `EN_CURSO` | FISIO |
| POST | `/citas/{id}/finalizar` | → `COMPLETADA` + nota de evolución | FISIO |
| POST | `/citas/{id}/no-show` | | ADMIN, RECEPCION |
| GET | `/publico/citas/{token}` · POST `/publico/citas/{token}/confirmar` · POST `/publico/citas/{token}/cancelar` | Enlace del recordatorio (RF-31) | público con token |

> Las transiciones de estado son **acciones** (`POST /citas/{id}/accion`) y no un `PATCH estado`, para que el backend aplique [[Reglas de negocio#RN-10 Estados de la cita|RN-10]].

### Planes y evolución
| Método | Ruta | Roles |
|---|---|---|
| GET/POST | `/pacientes/{id}/planes` | FISIO (ADMIN/RECEPCION: lectura) |
| PATCH | `/planes/{id}` | FISIO |
| POST | `/planes/{id}/cerrar` `{ estado, motivo }` | FISIO |
| GET | `/planes/{id}/evolucion` → serie de EVA por sesión | FISIO |
| GET/PUT | `/citas/{id}/nota` | FISIO |
| POST | `/notas/{id}/adendum` | FISIO |

### Pagos
| Método | Ruta | Roles |
|---|---|---|
| GET/POST | `/pagos` | ADMIN, RECEPCION |
| POST | `/pagos/{id}/anular` | ADMIN |
| GET/POST | `/pacientes/{id}/paquetes` | ADMIN, RECEPCION |
| GET | `/pacientes/{id}/saldo` | ADMIN, RECEPCION |
| GET | `/pagos/{id}/comprobante.pdf` | ADMIN, RECEPCION |

### Reportes
| Método | Ruta | Roles |
|---|---|---|
| GET | `/reportes/ocupacion?desde=&hasta=&agrupar=fisioterapeuta\|consultorio` | ADMIN |
| GET | `/reportes/inasistencias?desde=&hasta=` | ADMIN |
| GET | `/reportes/ingresos?desde=&hasta=&agrupar=servicio\|metodo` | ADMIN |
| GET | `/reportes/planes-en-riesgo` | ADMIN, FISIO |
| GET | `/reportes/{tipo}.xlsx` · `.pdf` | ADMIN |

## Ejemplos

### `GET /disponibilidad`
`?servicioId=2&modalidad=CLINICA&fisioterapeutaId=4&desde=2026-12-01&dias=3`
```json
{
  "data": [
    { "fisioterapeutaId": 4, "inicio": "2026-12-01T14:00:00Z", "fin": "2026-12-01T15:00:00Z", "consultorioId": 1 },
    { "fisioterapeutaId": 4, "inicio": "2026-12-01T15:00:00Z", "fin": "2026-12-01T16:00:00Z", "consultorioId": 2 }
  ]
}
```
**Algoritmo:** para cada día, se toman los bloques de `horarios_laborales`, se restan las citas activas (intervalo de bloqueo) y las ausencias, y lo libre se recorre en pasos de 15 min buscando huecos ≥ duración + buffers; en modalidad clínica, se asigna el primer consultorio libre.

### `POST /citas`
```json
{
  "pacienteId": 1520,
  "servicioId": 2,
  "fisioterapeutaId": 4,
  "modalidad": "DOMICILIO",
  "inicio": "2026-12-01T16:00:00Z",
  "direccionAtencion": "12 calle 5-40 zona 10, apto 3B",
  "referenciaDireccion": "Edificio gris frente al parque",
  "planId": 88,
  "notas": "Paciente post-operado de rodilla"
}
```
Respuesta `201`: la cita con `id`, `fin` calculado, `estado: "PROGRAMADA"`, buffers aplicados y `version: 1`.

## Portal del paciente (`/portal/*`, rol PACIENTE)
| Método | Ruta | Descripción |
|---|---|---|
| POST | `/auth/registro` | Registro: persona + usuario + paciente + consentimientos; envía correo de verificación (público) |
| GET | `/portal/servicios` | Catálogo reservable con precio vigente por modalidad |
| GET | `/portal/fisioterapeutas?servicioId=` | Fisios que ofrecen el servicio: foto, especialidades, biografía, **recargo vigente** |
| GET | `/portal/disponibilidad?servicioId=&modalidad=&fisioterapeutaId=&desde=&dias=` | Horarios libres; sin `fisioterapeutaId` = "cualquiera" (agrupa por hora) |
| POST | `/portal/reservas` | Crea la cita + orden. `pago: "EN_CLINICA"` → `PROGRAMADA`; `pago: "ONLINE"` → `PENDIENTE_PAGO` con `expiraEn` |
| POST | `/portal/ordenes/{id}/pagar` | Pago **simulado**: `{ numero, mesVence, anioVence, cvv, titular }` → 200 comprobante · 402 rechazado · 409 expirada |
| GET | `/portal/citas` · `/portal/citas/{id}` | Mis citas (próximas e historial) |
| POST | `/portal/citas/{id}/cancelar` · `/reprogramar` | Según la política (RN-06); reembolso simulado si aplica (RN-21) |
| GET | `/portal/ordenes` · `/portal/ordenes/{id}/comprobante.pdf` | Mis pagos y comprobantes |
| GET | `/portal/ejercicios` | Programa de ejercicios vigente |
| POST | `/portal/encuestas/{token}` | Responder la encuesta de satisfacción |
| GET/POST | `/portal/paquetes` | Paquetes a la venta / comprar (S) |
| POST | `/portal/lista-espera` | Unirse a la lista de espera (S) |

### `POST /portal/reservas`
```json
{
  "servicioId": 2,
  "modalidad": "CLINICA",
  "fisioterapeutaId": 4,
  "inicio": "2026-12-15T16:00:00Z",
  "pago": "ONLINE"
}
```
Respuesta `201`:
```json
{
  "cita": { "id": 912, "codigoReserva": "FK7H2K9Q", "estado": "PENDIENTE_PAGO", "fisioElegido": true },
  "orden": {
    "id": 455, "numero": "ORD-2026-000455",
    "detalles": [
      { "concepto": "SESION", "descripcion": "Sesión de fisioterapia (clínica)", "precioUnitario": 250.00 },
      { "concepto": "RECARGO_ELECCION_FISIO", "descripcion": "Elección: Lic. Ana Pérez", "precioUnitario": 50.00 }
    ],
    "total": 300.00
  },
  "expiraEn": "2026-12-01T15:10:00Z"
}
```

### `POST /portal/ordenes/{id}/pagar` → rechazo
```json
{ "error": { "code": "PAGO_RECHAZADO", "message": "Fondos insuficientes.", "details": { "codigoRespuesta": "51", "intentosRestantes": 2 } } }
```

## Dashboard
| Método | Ruta | Roles |
|---|---|---|
| GET | `/dashboard/resumen?fecha=` | Citas por estado, ocupación, ingresos, no-shows; filtrado por rol (FISIO solo lo suyo) |
| GET | `/dashboard/proximas-citas` | ADMIN, RECEPCION, FISIO |
| GET | `/dashboard/alertas` | ADMIN, RECEPCION |
| GET | `/dashboard/series?metrica=citas&dias=28` | ADMIN |
| GET | `/calendario?desde=&hasta=&vista=dia\|semana&fisioterapeutaId=` | Citas + bloques laborales + descansos + ausencias + feriados en una sola respuesta para pintar el calendario |

## Agregado el 01/12/2026

| Método | Ruta | Quién | Qué hace |
|---|---|---|---|
| POST | `/auth/forgot-password` | Público (5 por minuto) | Envía el enlace para restablecer. Siempre responde lo mismo, exista o no el correo |
| POST | `/auth/reset-password` | Público | `{token, email, password, password_confirmation}` · cierra todas las sesiones |
| GET | `/notificaciones` | Autenticado | `{noLeidas, data[], canal, tiempoReal:{key, puerto, esquema, evento}}` |
| POST | `/notificaciones/{id}/leer` · `/notificaciones/leer-todas` | Autenticado | Marca como leídas |
| POST | `/broadcasting/auth` | Autenticado (Bearer) | Autoriza el canal privado `private-App.Models.Usuario.{id}` de Reverb |
| GET | `/comprobantes/{orden}` | Personal o el paciente dueño | Devuelve un enlace firmado (30 min) al PDF |
| POST | `/citas/recurrentes` | Personal | `{pacienteId, servicioId, fisioterapeutaId, fechaInicio, hora, diasSemana[1-6], sesiones 2-30}` → `{creadas[], fallidas[]}` |
| GET | `/reportes/{ocupacion\|inasistencias\|ingresos}?desde=&hasta=` | Personal (ingresos solo ADMIN) | `{titulo, resumen[], tablas[]}` |
| GET | `/reportes/{tipo}/enlace?desde=&hasta=&formato=csv\|pdf` | Igual | Enlace firmado (10 min) para descargar |
| GET | `/auditoria?accion=&entidad=&usuarioId=&desde=&hasta=&page=` | ADMIN | Registro de cambios, 50 por página |

**Rutas web (fuera de `/api`):**
- `GET/POST /c/{token}` — página pública para que el paciente confirme o cancele desde el correo.
- `GET /documentos/comprobante/{orden}` y `GET /documentos/reporte/{tipo}` — solo con firma válida.

**Evento en tiempo real:** `aviso.cita` en `private-App.Models.Usuario.{id}`, con `{tipo, titulo, mensaje, citaId, codigo, inicio}`.
