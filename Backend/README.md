# Backend — FisioAgenda (Laravel 13 + SQLite)

API REST del sistema. La consume la app Flutter de `../Frontend`.

| | |
|---|---|
| Framework | Laravel 13 (PHP 8.5) |
| Base de datos | **SQLite** (incluido en PHP) → `database/database.sqlite` |
| Autenticación | Laravel Sanctum (tokens Bearer) · modelo `App\Models\Usuario` |
| Prefijo | `/api/v1` |
| Zona horaria | UTC en servidor/BD; la app muestra America/Guatemala |
| Idioma | `es` |

## Primer arranque
```
composer install
copy .env.example .env
php artisan key:generate
php artisan migrate --seed
php artisan serve
```
Si `database/database.sqlite` no existe, `migrate` ofrece crearlo. Para reiniciar la base desde cero:
```
php artisan migrate:fresh --seed
```
Probar: <http://localhost:8000/api/v1/ping> → `{"app":"FisioAgenda","status":"ok",...}`

## Cuentas de demostración (`DemoSeeder`, solo local)
| Rol | Correo |
|---|---|
| Admin | `admin@fisioagenda.test` |
| Recepción | `recepcion@fisioagenda.test` |
| Fisio + Admin | `ana@fisioagenda.test` (recargo Q50) |
| Fisio | `carlos@fisioagenda.test` (recargo Q35) · `sofia@fisioagenda.test` (sin recargo, va a domicilio) |
| Paciente | `paciente@fisioagenda.test` |

Contraseña: la de `SEED_PASSWORD` en `.env`; si está vacía, se usa el valor por defecto que está en `database/seeders/DemoSeeder.php`. Son personas ficticias.

## Base de datos
- **Migraciones** (fuente de verdad) en `database/migrations/2026_12_01_1000*`, una por dominio: personas y seguridad, catálogos, personal, pacientes, agenda, clínico, finanzas, notificaciones y auditoría, vistas.
- **61 tablas + 7 vistas + 36 restricciones CHECK.** SQLite no permite agregar `CHECK` con `ALTER TABLE`, así que `App\Support\Database\Sql::check()` los crea como triggers que abortan; en MySQL crea un `CHECK` nativo.
- **Concurrencia:** `config/database.php` usa `transaction_mode = IMMEDIATE`, `journal_mode = wal` y `busy_timeout = 5000`: dos reservas simultáneas no pueden validar a la vez.
- `database/sql/` contiene el DDL de referencia en dialecto MySQL; `seed.sql` lo carga `CatalogosSeeder`.
- **¿Volver a MySQL?** Cambiar `DB_CONNECTION=mysql` y `DB_*` en `.env`; las migraciones generan la sintaxis correcta para cada motor.

## Estructura relevante
```
Backend/
├── app/
│   ├── Models/                    # Usuario, Persona, PersonaContacto, Rol (más por crear)
│   ├── Support/Database/Sql.php   # CHECK y columnas generadas para SQLite/MySQL
│   ├── Http/Controllers/Api/V1/   # por crear
│   └── Services/                  # por crear: disponibilidad, citas, reservas, pagos
├── bootstrap/app.php              # apiPrefix api/v1, errores JSON
├── config/database.php            # ajustes de SQLite
├── database/
│   ├── migrations/
│   ├── seeders/                   # CatalogosSeeder, DemoSeeder
│   ├── sql/                       # referencia
│   └── database.sqlite            # (ignorado por git)
└── routes/api.php
```

## Pruebas
```
php artisan test
```
**75 pruebas · 395 verificaciones · todas en verde.** Usan SQLite en memoria y el reloj fijo en el lunes 14/12/2026 08:00 (Guatemala). Detalle en `Vault-Fisiokinesis/05 Gestión/Pruebas automatizadas.md`.

## Módulos implementados (57 endpoints)
| Módulo | Código principal |
|---|---|
| M01 Auth (login, bloqueo, refresh rotativo, registro de paciente) | `AuthController`, `TokenService`, `PersonaService` |
| M02 Usuarios y roles | `UsuarioController` |
| M12 Catálogos, precios con vigencia, feriados | `CatalogoController`, `TarifaService` |
| M05 Fisios, horarios con descansos, tarifas, ausencias | `FisioterapeutaController`, `AusenciaController`, `HorarioService` |
| M06 Pacientes (búsqueda sin tildes, datos clínicos auditados) | `PacienteController` |
| Motor de disponibilidad (traslapes, buffers, descansos, feriados, asignación por carga) | `DisponibilidadService` |
| M04 Citas y calendario | `CitaController`, `AgendaController`, `CitaService` |
| M08 Caja y órdenes | `OrdenController`, `OrdenService` |
| M07 Atención clínica y planes | `AtencionController` |
| M03 Dashboard | `DashboardController`, `DashboardService` |
| M09/M10 Portal + pago simulado | `PortalController`, `ReservaPortalService`, `Pagos/SimuladorPasarela` |

Errores siempre con el formato `{ "error": { "code", "message", "details" } }` (`bootstrap/app.php`, `App\Exceptions\ApiException`).

**Tarea programada:** `php artisan citas:expirar-retenciones` (cada minuto vía `php artisan schedule:work`) libera las reservas en línea no pagadas.

## Estado
- [x] Laravel 13 configurado (SQLite, `es`, `/api/v1`, Sanctum)
- [x] Migraciones v0.2 ejecutadas y verificadas
- [x] Auth completo (ADR-006) y RBAC por rol
- [x] Módulos M01–M10 del backend (ver tabla)
- [ ] M13 notificaciones por correo y recordatorios
- [ ] M11 reportes exportables, paquetes en el portal, archivos adjuntos
- [ ] Frontend Flutter
