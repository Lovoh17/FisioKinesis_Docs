---
tags: [diseño, arquitectura]
---

# Arquitectura

Volver a [[00 Inicio]] · Decisiones: [[Decisiones (ADR)]]

## Vista general
```mermaid
flowchart LR
    subgraph Clientes["Clientes Flutter (un solo código)"]
        W["Flutter Web<br/>Recepción / Admin"]
        M["Flutter Android/iOS<br/>Fisioterapeutas"]
        PP["Flutter móvil<br/>Portal paciente (fase 2)"]
    end

    subgraph Servidor
        API["API REST /api/v1<br/>(auth JWT + RBAC)"]
        JOB["Planificador de jobs<br/>recordatorios · no-shows · vencimientos"]
        FS[("Almacenamiento<br/>de archivos")]
    end

    DB[("SQLite<br/>archivo database.sqlite · WAL")]
    SMTP["Correo SMTP"]
    FCM["Firebase Cloud Messaging<br/>(push)"]
    WA["WhatsApp Business API<br/>(fase 2)"]

    W & M & PP -- HTTPS / JSON --> API
    API --> DB
    JOB --> DB
    API --> FS
    JOB --> SMTP & FCM & WA
```

> [!danger] Regla de oro
> **La app Flutter nunca se conecta directo a la base de datos.** Si lo hiciera, las credenciales de la BD viajarían dentro de la app (cualquiera las extrae del APK) y no habría control de roles real. Todo pasa por la API.

## Estructura del repositorio
Monorepo, con dos proyectos separados ([[Decisiones (ADR)#ADR-008 Monorepo Frontend y Backend]]):
```
Fisio-proyect/
├── Frontend/                 # Proyecto Flutter (ver nota Estructura del proyecto Flutter)
│   ├── lib/
│   ├── test/
│   └── pubspec.yaml
├── Backend/                  # API REST en Laravel 13 → nota Estructura del Backend Laravel
│   ├── app/ routes/ config/ …
│   └── database/
│       ├── migrations/       # fuente de verdad del esquema
│       └── sql/              # schema.sql, seed.sql (= nota Esquema de base de datos)
├── Vault-Fisiokinesis/       # esta documentación
├── README.md
└── .gitignore
```
| Carpeta | Se ejecuta con | Se despliega como |
|---|---|---|
| `Frontend/` | `flutter run` | Web estática (Nginx) + APK/AAB |
| `Backend/` | servidor de la API | Servicio en el VPS + archivo SQLite (con respaldo) |

## Capas
| Capa | Responsabilidad | Tecnología |
|---|---|---|
| Presentación | UI, navegación, estado de pantalla | Flutter + Riverpod + go_router → [[Estructura del proyecto Flutter]] |
| Cliente HTTP | Llamadas a la API, tokens, reintentos | `dio` con interceptores |
| API | Validación, autenticación, autorización, reglas de negocio | Laravel 13 + Sanctum → [[Estructura del Backend Laravel]] |
| Dominio / servicios | Disponibilidad, estados de cita, planes y pagos ([[Reglas de negocio]]) | Dentro del backend |
| Persistencia | Tablas, integridad, transacciones | MySQL 8 → [[Esquema de base de datos]] |
| Jobs | Tareas programadas | Laravel Scheduler + colas (`php artisan schedule:work`) |

## Flujo de autenticación
```mermaid
sequenceDiagram
    participant App as Flutter
    participant API
    participant DB as SQLite
    App->>API: POST /auth/login {email, password}
    API->>DB: buscar usuario + verificar hash
    API-->>App: {accessToken (15 min), refreshToken (7 d), usuario, rol}
    App->>App: guardar tokens en flutter_secure_storage
    App->>API: GET /citas (Authorization: Bearer access)
    API-->>App: 200 datos
    Note over App,API: access vencido
    App->>API: GET /citas → 401
    App->>API: POST /auth/refresh {refreshToken}
    API->>DB: validar + rotar refresh
    API-->>App: nuevos tokens
    App->>API: reintenta GET /citas
```

## Concurrencia al agendar
Ningún motor de los que usamos tiene *exclusion constraints*, así que dos recepcionistas (o un paciente en el portal) podrían reservar el mismo hueco al mismo tiempo. La solución es **serializar las escrituras** dentro de una transacción:

> **En SQLite (actual):** la conexión usa `transaction_mode = IMMEDIATE` (`config/database.php`). Cada `DB::transaction()` toma el candado de escritura de toda la base al empezar, así que dos reservas nunca validan al mismo tiempo; la segunda espera (`busy_timeout = 5 s`) y luego ve la cita de la primera. `lockForUpdate()` no hace nada en SQLite, pero se deja en el código para que funcione igual si se migra a MySQL.

Pasos (válidos en ambos motores):

1. `START TRANSACTION`
2. `SELECT id FROM fisioterapeutas WHERE id = ? FOR UPDATE`, luego el consultorio, luego el paciente (**siempre en ese orden** para evitar deadlocks).
3. Ejecutar la consulta de traslapes ([[Esquema de base de datos#Consulta de disponibilidad (resumen)]]).
4. Si no hay choque, `INSERT` en `citas`; si lo hay, `ROLLBACK` y responder **409 Conflict**.
5. `COMMIT`

Para editar se usa además el campo `version` (bloqueo optimista): `UPDATE ... WHERE id = ? AND version = ?`.

## Despliegue sugerido
| Entorno | Propuesta |
|---|---|
| Desarrollo | Docker Compose: `mysql:8` + API local; Flutter en emulador/Chrome |
| Producción | VPS (DigitalOcean/Hetzner/AWS Lightsail) con Docker; Nginx + Let's Encrypt; Flutter Web servido por Nginx; respaldo diario del archivo SQLite (`sqlite3 .backup`) a almacenamiento externo |
