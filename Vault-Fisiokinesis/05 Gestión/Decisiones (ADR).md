---
tags: [gestion, adr, decisiones]
---

# Decisiones de arquitectura (ADR)

Volver a [[00 Inicio]]

Formato: **Contexto → Decisión → Consecuencias**. Estados: ✅ Aceptada · 🟡 Propuesta · ❌ Rechazada.

---

### ADR-001 Flutter para el frontend
- **Estado:** ✅
- **Contexto:** se necesita una app para recepción (escritorio/web) y fisioterapeutas (tablet/móvil).
- **Decisión:** Flutter/Dart, con un solo código base para Web y Android (iOS opcional).
- **Consecuencias:** menos código duplicado. Flutter Web es más pesado en la primera carga; aceptable para uso interno.

### ADR-002 Tecnología del backend
- **Estado:** ✅ **Laravel** (decidido por el equipo, 30/11/2026)
- **Contexto:** Flutter no debe conectarse directo a la base de datos ([[Arquitectura#Vista general]]). Hace falta una API con autenticación, transacciones, tareas programadas (recordatorios) y envío de correo.
- **Opciones:**

| Opción | A favor | En contra |
|---|---|---|
| **A. Dart Frog** + `mysql_client` | Un solo lenguaje (Dart) en todo el equipo; se pueden compartir modelos | Ecosistema más chico: auth, migraciones, colas y scheduler hay que armarlos a mano |
| **B. Laravel (PHP)** + MySQL | Soporte de MySQL de primera; trae migraciones, Sanctum/JWT, scheduler, colas y correo; mucha documentación | Segundo lenguaje para el equipo |
| **C. Node.js (NestJS/Express)** + Prisma | Muy popular, buen tooling | Segundo lenguaje; más configuración inicial |
| ~~Serverpod~~ | Dart full-stack | Soporta PostgreSQL, no MySQL → descartado |

- **Recomendación:** **B (Laravel)** si se prioriza tener el sistema funcionando rápido y robusto; **A (Dart Frog)** si el equipo quiere aprender y trabajar solo en Dart.
- **Decisión final:** **Laravel 13** en `Backend/`. Ventajas que pesaron: soporte nativo de MySQL, migraciones, Sanctum, scheduler para recordatorios, colas y correo listos; PHP y Composer ya instalados en el equipo.

### ADR-003 Base de datos: SQLite (antes MySQL)
- **Estado:** ✅ **SQLite**, decidido por el equipo el 30/11/2026 (reemplaza la decisión inicial de MySQL 8)
- **Contexto:** el equipo no tiene MySQL instalado y PHP ya trae SQLite (`pdo_sqlite`, versión 3.51). Se quiere poder ejecutar las migraciones de inmediato y que cualquier integrante levante el proyecto sin instalar un servidor.
- **Decisión:** SQLite en un archivo (`Backend/database/database.sqlite`) con WAL, `busy_timeout` de 5 s y transacciones `IMMEDIATE`. Las migraciones se escriben con Blueprint y un helper (`App\Support\Database\Sql`) que genera CHECK y columnas generadas para **SQLite o MySQL**, así que migrar después es cambiar el `.env`.
- **Consecuencias:**
  - ➕ Cero instalación, la BD es un archivo, respaldo = copiar el archivo.
  - ➕ Integridad completa: FK, UNIQUE, CHECK (vía triggers), columnas generadas y vistas.
  - ➖ Una sola escritura a la vez: suficiente para una clínica (≈ 50 citas/día), no para miles de usuarios concurrentes.
  - ➖ `DECIMAL` se guarda como REAL → redondear a 2 decimales en las vistas y casts.
  - ➖ Sin `FULLTEXT` → búsquedas con `LIKE`.
  - 🔁 Si la clínica crece o se despliega con varios servidores: cambiar a MySQL 8 (las migraciones ya lo soportan).

### ADR-004 Riverpod + go_router
- **Estado:** ✅ (propuesta aceptada por defecto)
- **Decisión:** Riverpod para el estado y go_router para la navegación con redirects por rol.
- **Alternativas:** Bloc (más ceremonia), Provider (más limitado).

### ADR-005 Fechas en UTC
- **Estado:** ✅
- **Decisión:** guardar en UTC y mostrar en `America/Guatemala`. Los horarios laborales se guardan en hora local (`TIME`), porque representan "de 8:00 a 17:00" sin importar la fecha.
- **Consecuencias:** Guatemala no usa horario de verano, así que la conversión es estable (UTC−6).

### ADR-006 Autenticación con tokens Sanctum (access + refresh)
- **Estado:** ✅ (ajustada al elegir Laravel)
- **Decisión:** usar **Laravel Sanctum**. Al iniciar sesión se emiten dos tokens Bearer: uno de acceso (habilidad `access`, 15 min) y uno de refresco (habilidad `refresh`, 7 días). `POST /auth/refresh` revoca el de refresco usado y emite un par nuevo (rotación).
- **Consecuencias:** Sanctum guarda los tokens como hash en `personal_access_tokens` (con `expires_at`), así que **la tabla `refresh_tokens` del esquema original ya no hace falta** y se omite en las migraciones. Cerrar sesión de forma remota = borrar los tokens del usuario.

### ADR-007 Transiciones de estado como acciones
- **Estado:** ✅
- **Decisión:** `POST /citas/{id}/cancelar` en lugar de `PATCH {estado}`.
- **Consecuencias:** el backend controla RN-10 y registra `historial_citas` en un solo lugar.

### ADR-008 Monorepo Frontend y Backend
- **Estado:** ✅ (decidido por el equipo, 30/11/2026)
- **Contexto:** el equipo es pequeño y quiere todo el sistema en un solo lugar, pero con el cliente y el servidor bien separados.
- **Decisión:** un solo repositorio (monolito de repo) con dos proyectos independientes: `Frontend/` (Flutter) y `Backend/` (API + migraciones y scripts SQL en `Backend/database/`). La documentación vive en `Vault-Fisiokinesis/`. Ver [[Arquitectura#Estructura del repositorio]].
- **Consecuencias:**
  - Un solo clon, un solo historial y PRs que pueden tocar ambos lados (ej. endpoint + pantalla) de forma atómica.
  - Cada proyecto tiene sus propias dependencias y comandos; se compilan y despliegan por separado.
  - El Frontend solo conoce al Backend por HTTP (`API_BASE_URL`); no se importa código entre carpetas (salvo que se elija Dart Frog y se cree un paquete compartido de modelos más adelante).
