---
tags: [gestion, avance, estado]
actualizado: 2026-12-05
---

# Avance del proyecto

Volver a [[00 Inicio]] · Plan: [[Plan de trabajo]] · Pruebas: [[Pruebas automatizadas]] · Requerimientos: [[Requerimientos funcionales]]

> [!success] Resumen al 01/12/2026
> - **Requerimientos funcionales:** 57 de 62 completos y 5 pendientes (todos opcionales) → **≈ 92 % del total**.
> - **MVP (las 43 RF de prioridad M): 43 de 43 completas → 100 %.**
> - **El sistema funciona de punta a punta:** agenda en grilla, reserva en línea con pago simulado, atención con nota de evolución, dashboard, reportes exportables, correos de confirmación y recordatorio, avisos en tiempo real y auditoría de cambios.
> - Corre en la red local: app en `http://192.168.1.88:5555`, API en `:8000` y tiempo real (Reverb) en `:8080`.

## 1. Qué está construido

| Parte | Estado | Detalle |
|---|---|---|
| Documentación (vault) | ✅ | Contexto, 62 RF, 18 RNF, 22 reglas, casos de uso, validación, BD normalizada, API, pantallas, plan, riesgos, métricas, pruebas |
| Base de datos | ✅ | SQLite normalizada a 3FN, con migraciones Laravel ([[Esquema de base de datos]]) + tabla `notifications` de Laravel |
| Backend (API) | ✅ | Laravel 13 · **68 endpoints** en 14 módulos · **103 pruebas en verde (562 verificaciones)** |
| Frontend (app) | ✅ | Flutter Web · **22 pantallas** + grilla horaria · **23 pruebas en verde** · paleta de Fisiokinesis |
| Correo | ✅ (falta la contraseña) | Mailer propio de Laravel, emisor `lovoh17@gmail.com` por SMTP de Gmail, con respaldo al log |
| Tiempo real | ✅ | **Laravel Reverb** (WebSockets) + campana de avisos en la app |
| Datos de demostración | ✅ | 6 cuentas, 9 pacientes, ~57 citas con notas y pagos |

## 2. Avance por módulo

| Módulo | Estado | Pendiente (opcional) |
|---|---|---|
| M01 Autenticación (incluye recuperar contraseña) | ✅ | — |
| M02 Usuarios y roles | ✅ | — |
| M03 Dashboard | ✅ | — |
| M04 Agenda y citas (incluye citas recurrentes) | ✅ | — |
| M05 Horarios, descansos, ausencias | ✅ | — |
| M06 Pacientes y expediente | ✅ | Archivos adjuntos (RF-08) |
| M07 Atención clínica y planes | ✅ | Ejercicios para casa (RF-59) |
| M08 Caja y órdenes (incluye comprobante PDF) | ✅ | — |
| M09 Portal: reserva en línea (incluye QR) | ✅ | Lista de espera (RF-21), paquetes (RF-62) |
| M10 Pago en línea simulado | ✅ | — |
| M11 Reportes (ocupación, inasistencias, ingresos · Excel/PDF) | ✅ | — |
| M12 Catálogos y configuración | ✅ | — |
| M13 Notificaciones (correo + tiempo real + recordatorios) | ✅ | Encuesta de satisfacción (RF-60) |
| M14 Auditoría (pantalla para admin) | ✅ | — |

## 3. Requerimientos funcionales

**Completos (57):** RF-01 a RF-07, RF-09 a RF-20, RF-22 a RF-58, RF-61.

**Pendientes (5, prioridad baja):** RF-08 archivos adjuntos · RF-21 lista de espera · RF-59 ejercicios · RF-60 encuesta · RF-62 paquetes en el portal.

## 4. Trabajo del 30/11 al 01/12/2026

1. **Correos (RF-29, RF-30, RF-31)** con el mailer de Laravel:
   - Al paciente: cita creada, reprogramada, cancelada, pago aprobado (con comprobante) y recordatorios **24 h y 2 h antes** (solo entre 07:00 y 20:00).
   - Cada correo trae botones **Confirmar / Cancelar** que abren una página pública `/c/{token}` sin iniciar sesión.
   - Al fisio y a recepción: avisos de citas asignadas, reservas del portal y confirmaciones.
   - Si el correo falla, se reintenta hasta 3 veces y queda registrado.
2. **Avisos en tiempo real** con **Laravel Reverb**: campana con contador en la app. Si el WebSocket no conecta, la app consulta cada 60 s.
3. **Reportes por rango (RF-32 a RF-35):** ocupación por fisio y consultorio, inasistencias con motivos, ingresos por método y servicio (solo admin). Exportación a **Excel (CSV)** y **PDF**.
4. **Auditoría completa (RF-36):** altas y cambios de citas, pacientes, usuarios y pagos, con el antes y el después. Pantalla de consulta con filtros para el admin.
5. **Recuperar contraseña (RF-03)** por correo, **citas recurrentes (RF-20)**, **comprobante PDF (RF-28)** y **código QR (RF-58)**.
6. **Mensajes de validación en español.**

## 4b. Correcciones de QA (05/12/2026)

Los reportes de QA del 04/12 (roles Admin, Recepción y Fisioterapeuta) dejaron 12 fallos distintos, unos 20 detalles y 6 puntos por confirmar. Todos quedaron resueltos o verificados:

| QA | Corrección |
|---|---|
| F-01 / RF-02 / AF-03 Caja | Cada orden muestra **paciente, expediente y fecha de la cita**; buscador por paciente, expediente u orden; estado legible ("Pendiente de cobro", "Pago parcial") |
| RF-01 / AF-02 Recargo de Q 1,000 | Solo Admin puede cambiarlo (verificado: Recepción recibe 403). **Tope de Q 500**, confirmación arriba de Q 100 y queda en auditoría. El Q 1,000 se guardó en la copia de QA: se revierte desde Personal → Recargo |
| F-02 / RC-05 Acceso rápido | La contraseña demo por defecto ahora es `password`, igual que los botones del login |
| F-03 Orden con tildes | Pacientes ordenados sin tildes: Mejía, Méndez, Morales |
| F-04 / AF-07 / D-02 Auditoría | Dice "Paciente: María Ruiz (FK-000001)" en vez de "pacientes #11"; filtros por **usuario y rango de fechas** |
| F-05 / AF-05 / RD-04 / AD-02 / AD-03 / AD-04 / D-06 / AF-01 Reportes | Enteros sin ".0", montos "Q 1,234.00", horas con 2 decimales; recargos en columna aparte; todos los fisios aunque tengan 0; atajo activo marcado; el calendario abre en el mes actual |
| AD-01 PDF | Se abre directo en la pestaña (inline) |
| F-06 / F-07 / AF-06 / AD-07 / AD-09 Etiquetas | "En clínica", "Recepción", fechas dd/mm/aaaa y roles completos en el menú |
| D-01 Usuarios | El interruptor dice Activo/Inactivo y pide confirmación |
| D-04 Campana | Cada aviso dice "Ver cita →" y abre la cita |
| RD-01 Enlaces pegados | `#/pacientes` o `#/caja` abren esa pantalla después de restaurar la sesión o de iniciar sesión |
| AD-05 / RD-02 Citas pasadas | Tarjeta "Citas pasadas sin cerrar" en el Inicio |
| AD-06 | Tarjeta "Mis citas de hoy" para quien es fisio y admin/recepción |
| RD-03 Agenda | Citas de 45 min muestran el servicio; tooltip con el detalle |
| D-05 Demo | Los jueves trabajan los tres fisios |
| D-07 | La pantalla Caja ahora vive en `/caja` (`/pagos` redirige) |
| AD-08 Catálogos | Alta, edición y desactivación de consultorios, especialidades, técnicas y métodos de pago |
| D-03 Instalación | `iniciar.bat` y guía para Windows en el README |
| RC-01 / RC-02 / RC-03 / RC-04 | Verificado con pruebas: Recepción no entra a Usuarios, Auditoría ni Catálogos (ni escribiendo la dirección), no ve datos clínicos, no cambia recargos; sí ve Personal para gestionar horarios y ausencias (es parte de su trabajo) |

## 5. Cómo levantar todo

| Servicio | Dirección | Comando (desde la raíz) |
|---|---|---|
| App | `http://192.168.1.88:5555` | `php -S 0.0.0.0:5555 -t Frontend/build/web` |
| API | `http://192.168.1.88:8000/api/v1` | `php Backend/artisan serve --host=0.0.0.0 --port=8000` |
| Tiempo real | `ws://192.168.1.88:8080` | `php Backend/artisan reverb:start --host=0.0.0.0 --port=8080` |
| Recordatorios | — | `php Backend/artisan schedule:work` (cada minuto envía recordatorios y libera retenciones vencidas) |

Todos están en `.claude/launch.json` (`backend`, `frontend`, `reverb`, `scheduler`).

- **Cuentas:** `admin@`, `recepcion@`, `ana@`, `carlos@`, `sofia@`, `paciente@` + `fisioagenda.test`, contraseña `password`.
- La app detecta sola la IP para llamar a la API y a Reverb.
- Después de cambiar código del Frontend: `flutter build web --release` en `Frontend/`.

### Activar el envío real de correos

> [!warning] Falta un paso del dueño de la cuenta
> Gmail no acepta la contraseña normal. Hay que crear una **contraseña de aplicación**: Cuenta de Google → Seguridad → Verificación en 2 pasos (activarla) → **Contraseñas de aplicaciones**. Copiar los 16 caracteres en `Backend/.env`:
> ```
> MAIL_PASSWORD=xxxxxxxxxxxxxxxx
> ```
> y reiniciar el backend. Mientras tanto, los correos **no se pierden**: quedan escritos en `Backend/storage/logs/laravel.log`.

## 6. Lo que falta

| # | Tarea | Quién |
|---|---|---|
| 1 | Poner la contraseña de aplicación de Gmail | Dueño de la cuenta |
| 2 | Probar desde un celular en la misma red | Equipo |
| 3 | **Validar requerimientos con la clínica** (entrevista y cuestionario reales) | Equipo (lo exige la rúbrica) |
| 4 | **Bitácora del equipo** | Equipo (lo exige la rúbrica) |
| 5 | Extras: adjuntos, lista de espera, ejercicios, encuesta, paquetes | Opcional |
| 6 | Despliegue en un servidor (VPS + HTTPS) | Opcional |

## 7. Notas técnicas
- Sin cola de trabajos: los correos y avisos se envían después de guardar la operación y dentro de un `try/catch`, así un fallo de correo **nunca** impide crear o cancelar una cita.
- Las descargas (PDF, CSV) usan **enlaces firmados** que vencen en minutos.
- OneDrive a veces deja `Backend/bootstrap/cache`, `storage` o `Frontend/build` en solo lectura: se arregla con `attrib -R` o borrando `build/`.
- La base demo se reinicia con `php artisan migrate:fresh --seed` en `Backend/`.
