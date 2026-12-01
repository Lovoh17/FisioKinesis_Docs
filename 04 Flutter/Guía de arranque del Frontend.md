---
tags: [flutter, frontend, handoff, guia]
actualizado: 2026-12-01
para: agente o persona que construye el Frontend
---

# Guía de arranque del Frontend (handoff)

Volver a [[00 Inicio]] · Estructura: [[Estructura del proyecto Flutter]] · Paquetes: [[Paquetes y dependencias]] · Pantallas: [[Pantallas]] · Módulos: [[Módulos del sistema]]

> [!important] Misión
> Construir en **un día** la app Flutter de FisioAgenda en `Frontend/`, consumiendo la API Laravel que **ya está terminada y probada** (57 endpoints, 75 pruebas en verde). Prioridad: que se pueda **demostrar el flujo completo**: la clínica ve el dashboard y el calendario y agenda; el paciente reserva eligiendo un fisio (o cualquiera) y paga con la tarjeta simulada; el fisio atiende y registra la nota.
> **No hay que tocar el Backend.** Si falta algo en la API, anótalo en "Pendientes para el Backend" al final de esta nota y sigue con datos de la respuesta actual.

---

## 1. Entorno (Windows)

| Pieza | Estado | Dónde |
|---|---|---|
| Flutter SDK 3.50.1 (stable) | ✅ descargado, **no está en el PATH** | `C:\Users\linol\dev\flutter` |
| PHP 8.5 + Composer | ✅ | en el PATH |
| Backend Laravel 13 + SQLite | ✅ funcionando | `Backend/` |
| Android SDK | ❓ sin verificar | Para el día de hoy, usar **Flutter Web (Chrome)** para todo |

Agregar Flutter al PATH en la sesión de PowerShell actual:
```powershell
$env:Path += ";C:\Users\linol\dev\flutter\bin"
```
Dejarlo permanente para el usuario:
```powershell
[Environment]::SetEnvironmentVariable("Path", [Environment]::GetEnvironmentVariable("Path", "User") + ";C:\Users\linol\dev\flutter\bin", "User")
```
Verificar:
```powershell
flutter doctor
```

### Levantar el Backend (otra terminal)
```powershell
cd Backend; php artisan migrate:fresh --seed; php artisan serve
```
- API: `http://localhost:8000/api/v1` · salud: `GET /ping`
- **CORS** ya está abierto (`Access-Control-Allow-Origin: *`); Flutter Web en cualquier puerto puede llamar a la API con `Authorization: Bearer`.
- Para que las reservas en línea no pagadas se liberen solas, en una tercera terminal: `php artisan schedule:work` (opcional en la demo).

### Cuentas de demostración
Todas usan la contraseña de `SEED_PASSWORD` del `.env` del Backend. Si está vacía, se usa el valor por defecto de `Backend/database/seeders/DemoSeeder.php`. Son personas ficticias.

| Correo | Rol(es) | Para probar |
|---|---|---|
| `admin@fisioagenda.test` | ADMIN | Dashboard completo, usuarios, catálogos |
| `recepcion@fisioagenda.test` | RECEPCION | Calendario, agendar, pacientes, caja |
| `ana@fisioagenda.test` | FISIOTERAPEUTA + ADMIN | Lic. Ana · L, M, X, V 07–17 (almuerzo 12–13), sáb 08–12 · recargo **Q50** |
| `carlos@fisioagenda.test` | FISIOTERAPEUTA | Lic. Carlos · L–V 09–18 (almuerzo 13–14) · recargo **Q35** |
| `sofia@fisioagenda.test` | FISIOTERAPEUTA | Lic. Sofía · L, M, X, V 07–15 (pausa 11:30–12) · sin recargo · **va a domicilio** |
| `paciente@fisioagenda.test` | PACIENTE | Portal: reservar, pagar, mis citas |

---

## 2. Crear el proyecto
```powershell
cd Frontend; flutter create --org com.fisiokinesis --project-name fisioagenda --platforms web,android .
```
Luego agregar los paquetes base:
```powershell
flutter pub add flutter_riverpod go_router dio flutter_secure_storage intl timezone fl_chart flutter_localizations --sdk=flutter
```
> `flutter_localizations` es parte del SDK; si `pub add` falla con `--sdk`, agrégalo a mano en `pubspec.yaml` (`flutter_localizations: { sdk: flutter }`). Con el tiempo justo, **`freezed`/`json_serializable` son opcionales**: clases Dart a mano con `fromJson` alcanzan.

Ejecutar:
```powershell
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000/api/v1
```

Organizar `lib/` como dice [[Estructura del proyecto Flutter]] (feature-first: `core/` + `features/<modulo>/{data,domain,presentation}`), con Riverpod y go_router.

---

## 3. Contrato de la API (lo que de verdad responde)

> Todos los ejemplos son **respuestas reales** capturadas del servidor el 01/12/2026.

### 3.1 Reglas generales
| Tema | Regla |
|---|---|
| Base | `API_BASE_URL` = `http://localhost:8000/api/v1` |
| Cabeceras | `Accept: application/json`, `Content-Type: application/json`, `Authorization: Bearer <accessToken>` |
| JSON | `camelCase` |
| **Fechas** | La API **siempre** responde y recibe **ISO-8601 en UTC con `Z`** (`2026-12-08T15:00:00Z`). Mostrar en **America/Guatemala (UTC−6, sin horario de verano)**. Al enviar una hora elegida en pantalla, convertirla a UTC. Como Guatemala no cambia de horario, `DateTime.parse(iso).toUtc().subtract(Duration(hours: 6))` funciona; con el paquete `timezone` es más limpio |
| Horas de horario laboral | Vienen como `"07:00:00"` en **hora local** (no UTC) |
| Dinero | Números en quetzales (`300` = Q300.00). Formatear con `NumberFormat.currency(locale: 'es_GT', symbol: 'Q')` |
| Listas | `{ "data": [ ... ] }` |

### 3.2 Errores (formato único)
```json
{"error":{"code":"CITA_TRASLAPE","message":"El fisioterapeuta ya tiene una cita en ese horario.","details":{"recurso":"FISIOTERAPEUTA","citaId":1}}}
```
```json
{"error":{"code":"VALIDACION","message":"Los datos enviados no son válidos.","details":{"email":["The email field is required."],"password":["The password field is required."]}}}
```
| HTTP | `code` típicos | Qué hacer en la UI |
|---|---|---|
| 401 | `NO_AUTENTICADO`, `TOKEN_INVALIDO`, `CREDENCIALES_INVALIDAS` | Intentar `refresh` una vez; si falla, ir al login |
| 402 | `PAGO_RECHAZADO` (`details.codigoRespuesta`, `details.intentosRestantes`) | Mostrar el mensaje y ofrecer reintentar o "pagar en la clínica" |
| 403 | `PROHIBIDO` | Mensaje "sin permiso"; no debería pasar si el menú respeta el rol |
| 404 | `NO_ENCONTRADO` | — |
| 409 | `CITA_TRASLAPE` (`details.recurso`: FISIOTERAPEUTA / CONSULTORIO / PACIENTE), `TRANSICION_INVALIDA`, `VERSION_CONFLICTO`, `RESERVA_EXPIRADA`, `SIN_DISPONIBILIDAD` | Recargar horarios o la cita y avisar |
| 422 | `VALIDACION` (errores por campo en `details`), `FUERA_DE_HORARIO`, `FERIADO`, `FISIO_AUSENTE`, `FUERA_DE_VENTANA`, `LIMITE_CITAS`, `TARJETA_INVALIDA`, `MONTO_EXCEDE_SALDO`, `DESCANSO_INVALIDO`… | Mostrar `message`; si hay `details`, ponerlos bajo cada campo |
| 423 | `CUENTA_BLOQUEADA` | "Demasiados intentos, espere 15 min" |

> Los mensajes de **validación por campo** salen en inglés (Laravel no tiene aún el paquete de idioma español). Mostrar `error.message` arriba y, debajo de cada campo, un texto propio en español; o usar `details` tal cual en la demo.

### 3.3 Autenticación
`POST /auth/login` `{ "email", "password" }` →
```json
{"accessToken":"1|J6ZM…","refreshToken":"2|977W…","tokenType":"Bearer","expiresIn":900,
 "usuario":{"id":2,"email":"recepcion@fisioagenda.test","nombre":"Recepción Demo","roles":["RECEPCION"],"fisioterapeutaId":null,"pacienteId":null}}
```
- `accessToken` dura **15 min**; `refreshToken` **7 días** y **se usa una sola vez**.
- `POST /auth/refresh` `{ "refreshToken" }` → devuelve un **par nuevo** (guardar ambos).
- `POST /auth/logout` (con Bearer) · `GET /me` → el mismo objeto `usuario`.
- `POST /auth/registro` (portal) `{ nombres, apellidos, email, password, password_confirmation, telefono, fechaNacimiento?, sexo?, aceptaPrivacidad: true, aceptaTerminos: true }` → 201 con el mismo formato que login.
- **Interceptor de dio:** en un 401, llamar a `/auth/refresh` **una sola vez** (con un candado para que dos peticiones no refresquen a la vez), reintentar la petición original y, si vuelve a fallar, ir al login.
- **Ruteo por rol** (go_router redirect): `PACIENTE` → portal; `ADMIN`/`RECEPCION` → dashboard de la clínica; solo `FISIOTERAPEUTA` → "Mi agenda". Un usuario puede tener **varios roles** (Ana = ADMIN + FISIO).

### 3.4 Catálogos (llenar formularios) — `GET /catalogos`
Devuelve `servicios` (con `precios` por modalidad, p. ej. `{"CLINICA":250,"DOMICILIO":400,"HOSPITAL":450}`), `modalidades` (`codigo`, `nombre`, `bufferMin`), `consultorios`, `especialidades`, `tecnicas`, `metodosPago` (`enLinea`), `motivosCancelacion`, `tiposAusencia`, `estadosCita` (`codigo`, `nombre`, **`color`**, `esFinal`). **Cargarlo una vez al iniciar sesión y cachearlo.**

### 3.5 Objeto `Cita` (se repite en muchas respuestas)
```json
{"id":1,"codigoReserva":"74T6W9VW","estado":"PROGRAMADA","color":"#1E88E5",
 "inicio":"2026-12-08T15:00:00Z","fin":"2026-12-08T16:00:00Z",
 "bloqueoInicio":"2026-12-08T15:00:00Z","bloqueoFin":"2026-12-08T16:00:00Z",
 "modalidad":"CLINICA","consultorioId":1,"direccionId":null,"centroHospitalarioId":null,
 "servicioId":2,"servicio":"Sesión de fisioterapia","fisioterapeutaId":1,"fisioterapeuta":"Ana Pérez Demo",
 "fisioElegido":true,"pacienteId":1,"paciente":"María Ruiz Demo","planId":null,"canalReserva":"RECEPCION",
 "reservaExpiraEn":null,"citaOrigenId":null,"notas":null,"version":1,
 "orden":{"id":1,"numero":"ORD-2026-000001","estado":"ABIERTA","total":300,"pagado":0,"saldo":300}}
```
- `bloqueoInicio/Fin` incluye el tiempo de traslado (domicilio u hospital): pintarlo como franja tenue antes y después de la cita.
- Estados: `PENDIENTE_PAGO`, `PROGRAMADA`, `CONFIRMADA`, `EN_CURSO`, `COMPLETADA`, `CANCELADA`, `NO_ASISTIO`, `REPROGRAMADA`, `EXPIRADA`. Usar `color` + un **ícono** por estado (accesibilidad).
- `version`: enviarla en `confirmar` para el bloqueo optimista (opcional).

### 3.6 Clínica
| Pantalla | Llamadas |
|---|---|
| **Dashboard** | `GET /dashboard/resumen?fecha=YYYY-MM-DD` (fecha local; por defecto hoy) |
| **Calendario día/semana** | `GET /calendario?desde=YYYY-MM-DD&hasta=YYYY-MM-DD[&fisioterapeutaId=]` (máx. 31 días) |
| Nueva cita: horarios libres | `GET /disponibilidad?servicioId=&modalidad=&fisioterapeutaId=&desde=YYYY-MM-DD&dias=1..14` |
| Crear cita | `POST /citas` |
| Acciones | `POST /citas/{id}/confirmar` · `/check-in` · `/no-show` · `/cancelar` `{motivoId, canceladoPor: PACIENTE\|CLINICA, detalle?}` · `/reprogramar` `{inicio, fisioterapeutaId?, consultorioId?}` (arrastrar en el calendario = reprogramar) |
| Detalle | `GET /citas/{id}` (incluye `historial`, `cancelacion`, `asistencia`) · lista: `GET /citas?desde=ISO&hasta=ISO[&fisioterapeutaId&estado&pacienteId]` |
| Pacientes | `GET /pacientes?q=` (nombre sin tildes, teléfono, DPI o FK-000001) · `POST /pacientes` · `GET /pacientes/{id}` |
| Horarios y descansos | `GET /fisioterapeutas/{id}/horarios` · `PUT /fisioterapeutas/{id}/horarios` · `GET/POST /ausencias` · `POST /ausencias/{id}/aprobar\|rechazar` |
| Fisioterapeutas | `GET /fisioterapeutas[?servicioId=&domicilio=1]` |
| Caja | `GET /ordenes?conSaldo=1` · `GET /ordenes/{id}` · `POST /ordenes/{id}/pagos` `{metodo: EFECTIVO\|TARJETA_POS\|TRANSFERENCIA, monto, referencia?}` |
| Atención (fisio) | `POST /citas/{id}/iniciar` → `POST /citas/{id}/finalizar` `{evaInicial, evaFinal, observaciones, indicaciones, tecnicas:[ids]}` · `GET/PUT /citas/{id}/nota` · `POST /citas/{id}/nota/adendum` |
| Planes | `POST /pacientes/{id}/planes` `{diagnostico, objetivo?, sesionesPrescritas}` · `GET /planes/{id}` (incluye `evolucion` para la gráfica de EVA) · `POST /planes/{id}/cerrar` |
| Usuarios (admin) | `GET/POST /usuarios` · `PATCH /usuarios/{id}` |

**`POST /citas`** (recepción):
```json
{"pacienteId":1,"servicioId":2,"modalidad":"CLINICA","fisioterapeutaId":1,"fisioElegido":true,"inicio":"2026-12-08T15:00:00Z"}
```
- `fisioterapeutaId` vacío = "cualquiera": el backend asigna al de menor carga y no cobra recargo.
- `consultorioId` opcional: si no viene, se asigna uno libre.
- `DOMICILIO` exige `direccionId` (una dirección del paciente, viene en `GET /pacientes/{id}` → `direcciones`); `HOSPITAL` exige `centroHospitalarioId`.

**`GET /calendario`** (resumido):
```json
{"zonaHoraria":"America/Guatemala",
 "fisioterapeutas":[{"id":1,"nombre":"Lic. Ana Pérez Demo","color":"#2E7D32","especialidades":["Deportiva","Neurológica"],"recargoEleccion":50, "...":"..."}],
 "dias":[{"fecha":"2026-12-08","feriado":null,
   "fisioterapeutas":[{"id":1,"bloques":[{"inicio":"07:00:00","fin":"17:00:00","descansos":[{"inicio":"12:00:00","fin":"13:00:00","descripcion":"Almuerzo"}]}],"ausencias":[]}]}],
 "citas":[ /* objetos Cita */ ]}
```
Cómo pintarlo: columnas = fisios; filas de 15 min de 06:00 a 20:00. Gris = fuera de `bloques`; rayado = `descansos`; rojo tenue = `ausencias` o `feriado.cierraClinica`; blanco = libre (clic → nueva cita precargada con ese fisio y esa hora); encima, las citas con su `color`.

**`GET /dashboard/resumen`** (admin):
```json
{"fecha":"2026-12-08","alcance":"CLINICA",
 "citasHoy":{"total":1,"porEstado":{"PENDIENTE_PAGO":0,"PROGRAMADA":1,"CONFIRMADA":0,"EN_CURSO":0,"COMPLETADA":0,"CANCELADA":0,"NO_ASISTIO":0,"REPROGRAMADA":0}},
 "ocupacion":{"minutosDisponibles":1470,"minutosReservados":60,"porcentaje":4.1},
 "noShow30d":{"completadas":0,"noShows":0,"tasa":0},
 "proximasCitas":[ /* hasta 5 objetos Cita */ ],
 "ingresos":{"hoy":0,"mes":0},"porCobrar":300,
 "reservasPorCanal30d":{"PORTAL":0,"RECEPCION":1,"porcentajePortal":0},
 "alertas":{"pacientesConInasistencias":[],"ausenciasPorAprobar":0,"pagosRechazadosHoy":0,"retencionesPendientes":0}}
```
Un **fisio** recibe `alcance: "FISIOTERAPEUTA"`, solo sus datos y **sin** `ingresos`, `porCobrar`, `reservasPorCanal30d` ni `alertas`; la UI debe tolerar que falten.

**`PUT /fisioterapeutas/{id}/horarios`** (editor de horarios):
```json
{"vigenteDesde":"2026-12-07","bloques":[
  {"diaSemana":1,"horaInicio":"07:00","horaFin":"12:00","descansos":[{"horaInicio":"10:00","horaFin":"10:15","descripcion":"Pausa"}]},
  {"diaSemana":1,"horaInicio":"13:00","horaFin":"17:00"}]}
```
`diaSemana` 1 = lunes … 7 = domingo; horas `HH:mm` locales. Responde `{bloques, citasAfectadas:[{id, codigoReserva, inicio}]}`: si `citasAfectadas` no está vacío, mostrar la lista para reprogramarlas.

### 3.7 Portal del paciente (rol PACIENTE)
| Paso | Llamada |
|---|---|
| 1. Servicio | `GET /portal/servicios` → `precios` solo `CLINICA` y `DOMICILIO` |
| 2. Fisio o cualquiera | `GET /portal/fisioterapeutas?servicioId=&modalidad=` → `{ "cualquiera": {"recargoEleccion":0, ...}, "data": [ {id, nombre, especialidades, recargoEleccion, ...} ] }` |
| 3. Horarios | `GET /portal/disponibilidad?servicioId=&modalidad=&fisioterapeutaId?&desde=&dias=` (sin fisio → **un horario por hora**, ya asignado). El portal exige **≥ 2 h** y **≤ 60 días** de anticipación |
| 4. Resumen y forma de pago | Total = precio + recargo (si eligió fisio) |
| 5. Reservar | `POST /portal/reservas` `{servicioId, modalidad, fisioterapeutaId?, inicio, pago: "ONLINE"\|"EN_CLINICA", direccionId? (domicilio)}` |
| 6. Pagar (si ONLINE) | `POST /portal/ordenes/{ordenId}/pagar` `{numero, mesVence, anioVence, cvv, titular}` |
| Mis citas | `GET /portal/citas` → `{proximas:[Cita], historial:[Cita]}` · cancelar `POST /portal/citas/{id}/cancelar` `{detalle?}` · reprogramar `POST /portal/citas/{id}/reprogramar` `{inicio}` |
| Mis pagos | `GET /portal/ordenes` |

**Respuesta de `POST /portal/reservas`** con `pago: "ONLINE"` y fisio elegido (Carlos, +Q35):
```json
{"cita":{"id":2,"codigoReserva":"YKVU8NRA","estado":"PENDIENTE_PAGO","fisioElegido":true,"inicio":"2026-12-08T20:00:00Z", "...":"..."},
 "orden":{"id":2,"numero":"ORD-2026-000002","estado":"ABIERTA","total":285,"pagado":0,"saldo":285,
   "detalles":[{"concepto":"SESION","descripcion":"Sesión de fisioterapia (En clínica)","precioUnitario":250},
               {"concepto":"RECARGO_ELECCION_FISIO","descripcion":"Elección de fisioterapeuta: Lic. Carlos Méndez Demo","precioUnitario":35}],"pagos":[]},
 "expiraEn":"2026-12-01T02:45:51Z"}
```
- Con `ONLINE`, el horario queda **retenido 10 min** (`expiraEn`): mostrar **cuenta regresiva**. Si vence → 409 `RESERVA_EXPIRADA` (volver a elegir horario).
- Con `EN_CLINICA`: la cita queda `PROGRAMADA` y la orden con saldo; no hay checkout.

**Pago aprobado** (200):
```json
{"comprobante":{"pagoId":2,"autorizacion":"CYQ5II","marca":"VISA","ultimos4":"4242","monto":285,"fecha":"2026-12-01T02:35:51Z","aviso":"Pago simulado: no se realizó ningún cobro real."},
 "orden":{"...":"saldo 0"},"cita":{"estado":"PROGRAMADA","...":"..."}}
```
**Pago rechazado** (402):
```json
{"error":{"code":"PAGO_RECHAZADO","message":"Fondos insuficientes.","details":{"codigoRespuesta":"51","intentosRestantes":2}}}
```
**Tarjetas de prueba** (cualquier nombre, vencimiento futuro, CVV de 3 dígitos):

| Número | Resultado |
|---|---|
| `4242 4242 4242 4242` | Aprobada |
| `5555 5555 5555 4444` | Aprobada (Mastercard) |
| `4000 0000 0000 0002` | Rechazada (05) |
| `4000 0000 0000 9995` | Fondos insuficientes (51) |
| `4000 0000 0000 0069` | Tarjeta vencida (54) |

> [!warning] Obligatorio en la pantalla de pago
> Un aviso visible: **"Modo demostración: no se realizan cobros reales"**. Nunca guardar el número de tarjeta en el dispositivo; se envía una vez y se descarta.

---

## 4. Orden de trabajo sugerido (1 día)

| # | Bloque | Pantallas ([[Pantallas]]) | Listo cuando… |
|---|---|---|---|
| 1 | **Base** (≈1 h) | — | Proyecto creado; tema Material 3; `dio` + interceptor (Bearer + refresh); `flutter_secure_storage`; utilidades de fecha (UTC ↔ Guatemala) y moneda; modelo de error `ApiException(code, message, details)`; go_router con redirect por rol |
| 2 | **Login** | P01 | Entran las 6 cuentas demo y cada rol cae en su pantalla de inicio |
| 3 | **Portal: reservar + pagar** ⭐ | P19, P20, P21 | Paciente elige servicio → "cualquiera" o fisio (con recargo visible) → horario → resumen → paga con 4242 (aprobado) y con 9995 (ve el rechazo); cuenta regresiva; "Mis citas" con cancelar |
| 4 | **Dashboard** ⭐ | P17 | Tarjetas de KPIs + próximas citas + alertas; el fisio ve su versión reducida |
| 5 | **Calendario** ⭐ | P02 | Vista día por fisio con bloques, descansos, ausencias y citas coloreadas; clic en un hueco → nueva cita |
| 6 | **Nueva cita (recepción)** | P03 | Buscar paciente, servicio, modalidad, fisio o cualquiera, horarios libres, crear; mostrar 409/422 de forma entendible |
| 7 | **Detalle de cita + acciones** | P04 | Confirmar, llegada, no-show, cancelar con motivo, reprogramar |
| 8 | **Atención (fisio)** | P07, P08 | "Mi agenda" del día → iniciar → nota (EVA con slider, técnicas como chips) → finalizar |
| 9 | Si sobra tiempo | P18, P10, P05/P06, P09 | Editor de horarios con descansos; caja; ficha del paciente; plan con gráfica de EVA (`fl_chart`) |

⭐ = lo que más se luce en la demo. Arrastrar para reprogramar en el calendario es **opcional**: con un botón "Reprogramar" alcanza ([[Riesgos]] R13).

---

## 5. Definición de "terminado"
- [ ] Corre con `flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000/api/v1` sin errores en consola
- [ ] `flutter analyze` sin errores
- [ ] Cada pantalla maneja **cargando, vacío y error** (con botón de reintentar)
- [ ] Todas las fechas se ven en hora de Guatemala, formato `dd/MM/yyyy` y hora `h:mm a`
- [ ] Al menos pruebas unitarias de: conversión de fechas, parseo de `Cita` y de `ApiException`
- [ ] El flujo ⭐ completo se puede demostrar con las cuentas demo
- [ ] Actualizar [[00 Inicio]] (fila "App Flutter") y esta nota con lo hecho y lo pendiente

## 6. Detalles que ahorran tiempo
- Los **nombres de fisio** vienen con título en `calendario`/`fisioterapeutas` ("Lic. Ana Pérez Demo") y sin título dentro de `Cita` ("Ana Pérez Demo"). Usar `fisioterapeutaId` para cruzar datos, no el nombre.
- `GET /disponibilidad` puede devolver muchos horarios (cada 15 min): agruparlos por mañana y tarde.
- Para la demo, el **martes o miércoles siguiente** tiene a los 3 fisios trabajando. Jueves solo trabaja Carlos; domingo la clínica cierra; el 24, 25 y 31 de diciembre hay feriados.
- Si la BD queda "sucia" después de probar: `php artisan migrate:fresh --seed` en `Backend/` la reinicia (borra todo y crea los datos demo).
- Referencias del Backend: `Backend/README.md`, `Backend/routes/api*.php` (todas las rutas) y `Backend/tests/Feature/*` (ejemplos de uso de cada endpoint).

## 7. Pendientes para el Backend (llenar mientras trabajas)
> Si una pantalla necesita algo que la API no da, anotarlo aquí con el endpoint y el campo, y seguir con lo disponible.

- [ ] Mensajes de validación en español (instalar las traducciones de Laravel)
- [ ] (agregar aquí)
