---
tags: [backend, laravel, arquitectura]
---

# Estructura del Backend Laravel

Volver a [[00 Inicio]] · [[Arquitectura]] · [[API REST]] · [[Esquema de base de datos]]

**Laravel 13 · PHP 8.5 · Sanctum · SQLite** — carpeta `Backend/` del monorepo.

## Configuración actual
| Ajuste | Valor | Dónde |
|---|---|---|
| Prefijo de la API | `/api/v1` | `bootstrap/app.php` → `apiPrefix` |
| Base de datos | `sqlite` · `database/database.sqlite` (WAL, `IMMEDIATE`, busy 5 s) | `.env` → `DB_CONNECTION`, `config/database.php` |
| Auth | Modelo `App\Models\Usuario` (tabla `usuarios`, columna `password_hash`) | `config/auth.php` |
| Zona horaria | `UTC` ([[Decisiones (ADR)#ADR-005 Fechas en UTC]]) | `config/app.php` |
| Idioma | `es` | `.env` → `APP_LOCALE` |
| Auth | Sanctum (`auth:sanctum`) | `routes/api.php` |
| Errores | JSON en `api/*` | `bootstrap/app.php` → `withExceptions` |
| Endpoints actuales | `GET /ping` (público) · `GET /me` (protegido) | `routes/api.php` |

## Organización del código (convención a seguir)
```
app/
├── Enums/                      # EstadoCita, Modalidad, Rol… (PHP enums respaldados por string)
├── Http/
│   ├── Controllers/Api/V1/     # CitaController, PacienteController… (delgados)
│   ├── Requests/               # FormRequest: validación de cada endpoint
│   ├── Resources/              # JsonResource: salida en camelCase
│   └── Middleware/             # RolMiddleware (RBAC)
├── Models/                     # Usuario, Paciente, Cita… ($table en español)
├── Services/                   # Lógica de negocio
│   ├── DisponibilidadService   # RN-01, RN-02, RN-04 + horarios libres
│   ├── CitaService             # crear/reprogramar/cancelar en transacción con lockForUpdate()
│   ├── PlanService             # RN-09
│   ├── ReservaPortalService    # RN-15, RN-16, RN-17: asignación, recargo, retención
│   ├── OrdenService            # órdenes, detalles, saldo
│   └── Pagos/
│       ├── PasarelaPagoInterface
│       └── SimuladorPasarela   # Luhn + tarjetas de prueba (RN-18)
├── Policies/                   # permisos por recurso (matriz de [[Actores y roles]])
├── Jobs/                       # EnviarRecordatorio, ExpirarRetenciones (cada minuto)
├── Console/ (routes/console.php)  # schedule: recordatorios c/5 min, no-shows, vencimientos
└── Exceptions/                 # CitaTraslapeException → 409, ReglaNegocioException → 422
```

**Flujo de una petición:** Ruta → Middleware (`auth:sanctum`, rol) → FormRequest (valida) → Controller → Service (reglas + transacción) → Model → Resource (JSON).

## Ejemplo: agendar sin doble reserva
```php
DB::transaction(function () use ($datos) {
    Fisioterapeuta::whereKey($datos['fisioterapeuta_id'])->lockForUpdate()->first();
    if ($datos['consultorio_id'] ?? null) {
        Consultorio::whereKey($datos['consultorio_id'])->lockForUpdate()->first();
    }
    Paciente::whereKey($datos['paciente_id'])->lockForUpdate()->first();

    $this->disponibilidad->validarOFallar($datos);   // lanza CitaTraslapeException (409)

    return Cita::create($datos);
});
```

## Pendientes inmediatos (Sprint 0)
- [x] Migraciones de FisioAgenda v0.2 (61 tablas + 7 vistas + CHECK) ejecutadas en SQLite
- [x] Modelo `Usuario` como modelo de autenticación; roles vía `usuario_rol` (N:M) y datos personales vía `persona`
- [x] Seeders: `CatalogosSeeder` (carga `sql/seed.sql`) y `DemoSeeder` (admin, recepción, 3 fisios con horarios y descansos, 1 paciente)
- [ ] `POST /auth/login`, `/auth/refresh`, `/auth/logout` ([[Decisiones (ADR)#ADR-006 Autenticación con tokens Sanctum (access + refresh)]]).
- [ ] Configurar CORS para Flutter Web (`config/cors.php`).

## Comandos útiles
```powershell
php artisan serve
php artisan route:list --path=api
php artisan make:model Paciente -mfs
php artisan migrate:fresh --seed
php artisan schedule:work
php artisan test
```
