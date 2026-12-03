# Frontend — FisioAgenda (Flutter)

> Guía completa: `Vault-Fisiokinesis/04 Flutter/Guía de arranque del Frontend.md` (entorno, cuentas demo, contrato de la API, orden de trabajo).

App Flutter con un solo código base:
- **Web**: recepción, administración y portal del paciente (para la demo, todo corre en el navegador)
- **Android** (después): fisioterapeutas y pacientes

## Levantar todo
Flutter 3.50.1 está en `C:\Users\linol\dev\flutter`:
```
$env:Path += ";C:\Users\linol\dev\flutter\bin"
```
1. Backend (otra terminal): `cd ..\Backend; php artisan migrate:fresh --seed; php artisan serve`
   - El seed crea usuarios demo **y una agenda de demostración** (pacientes, citas pasadas con nota y pago, citas de hoy y próximas).
2. App: `flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000/api/v1`
   (o `-d web-server --web-port=5555` para abrirla en cualquier navegador).

Cuentas: `admin@`, `recepcion@`, `ana@`, `carlos@`, `sofia@`, `paciente@` + `fisioagenda.test`, contraseña = `SEED_PASSWORD` del `.env` del Backend. El login tiene botones de acceso rápido.

## Diseño
- Paleta de Fisiokinesis en `lib/core/theme/app_theme.dart` (clase `Marca`): azul cielo `#6EC2EE`, azul `#1478B4` (primario), magenta `#D8066B` (acento) y lima `#C7D319` (detalles).
- Componentes de marca en `lib/core/widgets/brand.dart`: `BrandLogo`, `PageHeader`, `PageBody`, `KpiCard`, `SectionCard`.
- La agenda del día es una grilla horaria (`features/agenda/presentation/agenda_grilla.dart`): clic en un hueco libre → nueva cita con fisio y hora precargados.

## Problema conocido: OneDrive
El proyecto está dentro de OneDrive, que sincroniza la carpeta `build/` mientras Flutter escribe en ella. Si aparece *"Flutter failed to delete a directory at build\..."*, cerrar `flutter run`, borrar `build/` y volver a correr. Para evitarlo: en OneDrive, marcar `Frontend\build` como "liberar espacio" o mover el proyecto fuera de OneDrive.

## Reglas
- Todo acceso a datos va a la API del Backend (`API_BASE_URL`); nunca a la base de datos directo.
- Tokens: caché en memoria + `shared_preferences` en web / almacenamiento seguro en móvil (`features/auth/data/token_storage.dart`). El refresh token se usa una sola vez.
- Las fechas llegan y se envían en UTC (`...Z`) y se muestran en `America/Guatemala`.
- El pago es **simulado**: la pantalla de pago debe decir "Modo demostración: no se realizan cobros reales".
