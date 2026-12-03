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

## Arranque rápido (cuando estén listos los proyectos)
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

La app arma sola la URL de la API con la misma IP desde la que se abrió. Cuentas demo: `*@fisioagenda.test`, contraseña = `SEED_PASSWORD` de `Backend/.env`. Estado detallado: `Vault-Fisiokinesis/05 Gestión/Avance del proyecto.md`.
