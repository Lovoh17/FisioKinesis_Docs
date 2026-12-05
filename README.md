# FisioAgenda

Sistema de gestión de citas y atención para la clínica de fisioterapia **Fisiokinesis**.

Monorepo con dos proyectos separados:

```
Fisio-proyect/
├── Frontend/            # App Flutter (Web para recepción/admin, Android para fisioterapeutas)
├── Backend/             # API REST (Laravel) + base de datos SQLite
│   └── database/        # migrations/ (fuente de verdad) y sql/ (referencia)
└── Vault-Fisiokinesis/  # Documentación (abrir como vault en Obsidian → "00 Inicio")
```

| Parte | Tecnología | Detalle |
|---|---|---|
| Frontend | Flutter / Dart | [Frontend/README.md](Frontend/README.md) |
| Backend | Laravel 13 (PHP 8.5) + Sanctum | [Backend/README.md](Backend/README.md) |
| Base de datos | SQLite (archivo `Backend/database/database.sqlite`) | [Backend/database](Backend/database) |
| Documentación | Obsidian | `Vault-Fisiokinesis/00 Inicio.md` |

## Arranque rápido en Windows (recomendado)

### 1. Instalar las herramientas (una sola vez)
| Herramienta | Cómo instalarla | Comprobar |
|---|---|---|
| **PHP 8.4+** y **Composer** | En PowerShell: `Set-ExecutionPolicy Bypass -Scope Process -Force; iex ((New-Object System.Net.WebClient).DownloadString('https://php.new/install/windows/8.4'))` (instala PHP, Composer y Laravel y los agrega al PATH) | `php -v` y `composer -V` |
| **Flutter** (solo si va a compilar la app) | Descargar el ZIP de https://docs.flutter.dev/get-started/install/windows, descomprimir en `C:\dev\flutter` y agregar `C:\dev\flutter\bin` al PATH | `flutter --version` |
| **Git** | https://git-scm.com/download/win | `git --version` |

**Agregar una carpeta al PATH en Windows:** tecla Windows → escriba *variables de entorno* → "Editar las variables de entorno del sistema" → **Variables de entorno…** → en *Variables de usuario* elija **Path** → **Editar** → **Nuevo** → pegue la carpeta (por ejemplo `C:\dev\flutter\bin`) → Aceptar en todo. **Cierre y vuelva a abrir** la terminal para que tome el cambio.

### 2. Arrancar
Doble clic en **`iniciar.bat`** (en la raíz del proyecto). La primera vez:
- instala las dependencias de PHP,
- crea `Backend/.env` y la base de datos con datos de demostración,
- compila la app web si no está compilada.

Después abre 4 ventanas (API `:8000`, tiempo real `:8080`, recordatorios y app `:5555`) y el navegador en `http://localhost:5555`. Para detener todo, cierre esas ventanas.

**Cuentas demo:** `admin@`, `recepcion@`, `ana@`, `carlos@`, `sofia@`, `paciente@` + `fisioagenda.test`, contraseña **`password`** (los botones de *Acceso rápido* del login usan la misma).

**Correos reales (opcional):** poner en `Backend/.env` → `MAIL_PASSWORD=` una contraseña de aplicación de Gmail (se comparte por privado, nunca en el repo). Sin ella, los correos quedan en `Backend/storage/logs/laravel.log`.

**Reiniciar los datos de demostración:** en `Backend/`, `php artisan migrate:fresh --seed`.

### Problemas comunes
| Mensaje | Solución |
|---|---|
| `"php" no se reconoce como un comando` | PHP no está en el PATH: repetir el paso 1 y abrir una terminal nueva |
| `bootstrap/cache directory must be present and writable` | OneDrive dejó la carpeta en solo lectura: `attrib -R Backend\bootstrap\cache /S /D` (el `.bat` ya lo hace) |
| `failed to delete a directory` al compilar Flutter | OneDrive bloqueó `Frontend\build`: borrar esa carpeta y volver a compilar |
| "Correo o contraseña incorrectos" con el acceso rápido | La base se sembró con otra contraseña: `php artisan migrate:fresh --seed` en `Backend/` |

## Arranque manual (cualquier sistema)
1. Backend: `cd Backend`, `composer install`, copiar `.env.example` a `.env`, `php artisan key:generate`, `php artisan migrate --seed`, `php artisan serve` (ver su README).
2. Probar `http://localhost:8000/api/v1/ping`.
3. Correr la app desde `Frontend/`:
   ```
   flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000/api/v1
   ```

La regla principal: **el Frontend nunca se conecta directo a la base de datos**; todo pasa por la API del Backend.

## Usar desde otros dispositivos de la red local
1. API: `php Backend/artisan serve --host=0.0.0.0 --port=8000`
2. App (compilada en `Frontend/build/web` con `flutter build web --release`): `php -S 0.0.0.0:5555 -t Frontend/build/web`
3. Desde el celular o la laptop, en el mismo Wi-Fi: `http://<IP-de-la-PC>:5555` (hoy `192.168.1.88`; ver con `ipconfig`).

La app arma sola la URL de la API con la misma IP desde la que se abrió. Cuentas demo: `*@fisioagenda.test`, contraseña `password` (o la de `SEED_PASSWORD` en `Backend/.env`). Estado detallado: `Vault-Fisiokinesis/05 Gestión/Avance del proyecto.md`.
