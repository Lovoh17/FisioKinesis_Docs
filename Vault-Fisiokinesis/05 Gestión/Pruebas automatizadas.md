---
tags: [gestion, calidad, pruebas]
actualizado: 2026-12-01
---

# Pruebas automatizadas (Backend)

Volver a [[00 Inicio]] · Métricas: [[Métricas de calidad]] · API: [[API REST]]

**Resultado actual: Backend 103 pruebas · 562 verificaciones · 0 fallas** (`php artisan test`) · **Flutter 23 pruebas en verde** (`flutter test`) · `flutter analyze` sin problemas.

## Cómo correrlas
```powershell
cd Backend; php artisan test
```
Cada prueba usa una BD SQLite en memoria con todas las migraciones y los datos de demostración, y fija el reloj en el **lunes 14/12/2026 a las 08:00 de Guatemala**, así los resultados no dependen del día en que se corran.

## Qué cubre cada archivo
| Archivo | Módulo | Pruebas | Lo más importante que verifica |
|---|---|---|---|
| `tests/Feature/AuthTest.php` | M01 | 10 | Login con roles, 401 con formato estándar, **bloqueo tras 5 intentos**, el refresh token no sirve como acceso, **rotación** del refresh, vencimiento a los 15 min, registro de paciente con consentimientos, logout revoca |
| `tests/Feature/ConfiguracionClinicaTest.php` | M02 · M12 · M05 | 12 | Admin crea un fisio con servicios y recargo; recepción no administra usuarios; precios con vigencia sin tocar el pasado; horario con **descansos**; descanso fuera del bloque, bloques traslapados, fuera del horario de la clínica o en domingo → 422; ausencias solicitadas y aprobadas |
| `tests/Feature/AgendaClinicaTest.php` | M06 · M04 · M08 | 24 | Búsqueda **sin tildes**; recepción no ve datos clínicos; fisio solo ve a sus pacientes; código de reserva y orden con recargo; **almuerzo, día libre y feriado rechazados**; traslape de fisio, paciente y consultorio (409); **buffer de 30 min a domicilio**; ausencias; asignación al de menor carga; transiciones válidas e inválidas; bloqueo optimista; cancelación tardía; reprogramar con **rollback** si el horario está ocupado; horarios libres alrededor del almuerzo; calendario; cobro parcial y total |
| `tests/Feature/PortalTest.php` | M09 · M10 | 20 | Servicios y fisios con recargo; anticipación mínima de 2 h; "cualquiera" sin horas repetidas; **reserva con fisio elegido (Q250 + Q50) y pago aprobado**; pago en clínica sin recargo; rechazo con código 51 y reintento; 3 rechazos agotan; tarjeta inválida no llega a la pasarela; **la retención bloquea el horario y se libera a los 10 min**; comando de expiración; ventana de 60 días; máximo 3 citas; domicilio; **reembolso simulado** al cancelar a tiempo; tardía sin reembolso; un paciente no toca citas ajenas; **nunca se guarda el número completo de la tarjeta** |
| `tests/Feature/AtencionDashboardTest.php` | M07 · M03 | 8 | Flujo llegada → iniciar → finalizar con nota y técnicas; otro fisio no puede atender; EVA 11 rechazada; nota editable 48 h y luego solo adendum; **plan cuenta sesiones desde las citas** (vista, no contador); dashboard con ocupación exacta (1470 min laborales), ingresos y por cobrar; fisio sin finanzas; tasa de no-show y bloqueo de reserva en línea por reincidencia |
| `tests/Feature/NotificacionesTest.php` | M13 | 9 | Correo al crear, reprogramar y cancelar; aviso al fisio y a recepción en la base; recordatorios 24 h y 2 h dentro de 07:00–20:00; cancelar borra recordatorios; reintentos; confirmar y cancelar por enlace público; **autorización del canal privado de Reverb** |
| `tests/Feature/CierreMvpTest.php` | M01 · M04 · M11 · M08 · M14 | 9 | Recuperar contraseña (misma respuesta exista o no el correo); mensajes en español; citas recurrentes con choques reportados; reportes por rango; exportación con **enlace firmado**; comprobante PDF solo del dueño; auditoría solo admin |
| `tests/Feature/CorreccionesQaTest.php` | QA 04/12 | 10 | Caja con paciente y búsqueda; orden con tildes; tope y confirmación del recargo (Recepción 403); permisos de Recepción; auditoría legible con filtros; reportes formateados; PDF inline; gestión de catálogos; citas sin cerrar; contraseña demo |

## Defectos que las pruebas encontraron (y se corrigieron)
| Defecto | Cómo se detectó | Corrección |
|---|---|---|
| El refresh token respondía 403 en vez de 401 | `AuthTest` | Mapeo de `MissingAbilityException` envuelta |
| Las vistas `v_*_vigente` usan la fecha UTC del motor, no la de Guatemala ni la del reloj de la app | `ConfiguracionClinicaTest` | `TarifaService` calcula precios y recargos vigentes en PHP con fecha local |
| Buscar "juana per" no encontraba "Juana **Pé**rez" | `AgendaClinicaTest` | Función `sin_acentos()` registrada en la conexión SQLite |
| `CHECK fin_real > inicio_real` rechazaba atenciones iniciadas y terminadas en el mismo segundo | `AtencionDashboardTest` | Cambiado a `>=` (migración y `schema.sql`) |
| SQLite comparaba el saldo de la vista contra `'0.004'` como texto → "por cobrar" daba 0 | `AtencionDashboardTest` | Literal numérico en la consulta |
| Horas guardadas como `07:00` vs `07:00:00` rompían la comparación de texto | Revisión al escribir el motor | Todas las horas se normalizan a `HH:MM:SS` |

## Pendiente
- Pruebas de **concurrencia real** (50 reservas simultáneas): no se pueden hacer dentro de PHPUnit. Hacerlas con k6 o JMeter contra el servidor (métrica "0 dobles reservas").
- Pruebas de widgets de punta a punta del Frontend (hoy son pruebas unitarias de rutas, permisos y modelos).
