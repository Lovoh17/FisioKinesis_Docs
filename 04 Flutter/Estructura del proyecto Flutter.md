---
tags: [flutter, arquitectura]
---

# Estructura del proyecto Flutter

Volver a [[00 Inicio]] · Paquetes: [[Paquetes y dependencias]] · Estilo: [[Convenciones de código]]

## Enfoque
- **Feature-first + capas** (inspirado en Clean Architecture, sin exagerar): cada feature tiene `data` → `domain` → `presentation`.
- **Estado:** Riverpod (con generador). **Navegación:** go_router con *guards* por rol. **HTTP:** dio.
- **Un solo proyecto** para Web (recepción/admin) y Android/iOS (fisioterapeutas). El layout se adapta según el ancho de pantalla y el rol.

## Árbol de carpetas
El proyecto Flutter vive directamente en `Frontend/` del monorepo ([[Arquitectura#Estructura del repositorio]]). Se crea con:
```powershell
cd Frontend; flutter create --org com.fisiokinesis --project-name fisioagenda --platforms web,android .
```

```
Frontend/
├── lib/
│   ├── main.dart
│   ├── app.dart                      # MaterialApp.router, tema, localización
│   ├── core/
│   │   ├── config/                   # env (baseUrl), constantes
│   │   ├── network/
│   │   │   ├── dio_client.dart       # baseUrl, timeouts
│   │   │   ├── auth_interceptor.dart # agrega Bearer, refresca en 401
│   │   │   └── api_exception.dart    # mapea {error:{code,...}} → excepción tipada
│   │   ├── router/
│   │   │   ├── app_router.dart       # rutas go_router
│   │   │   └── role_guard.dart       # redirect según rol
│   │   ├── theme/                    # Material 3, colores de estado de cita
│   │   ├── utils/                    # fechas (UTC ↔ America/Guatemala), formato Q
│   │   └── widgets/                  # botones, campos, EmptyState, ErrorView
│   ├── features/
│   │   ├── auth/
│   │   │   ├── data/                 # auth_api.dart, auth_repository_impl.dart, token_storage.dart
│   │   │   ├── domain/               # usuario.dart, rol.dart, auth_repository.dart
│   │   │   └── presentation/         # login_page.dart, auth_controller.dart
│   │   ├── agenda/                   # P02, P07: vista día/semana
│   │   ├── citas/                    # P03, P04: crear, reprogramar, acciones de estado
│   │   ├── disponibilidad/           # consulta de horarios libres
│   │   ├── pacientes/                # P05, P06
│   │   ├── atencion/                 # P08: nota de evolución
│   │   ├── planes/                   # P09
│   │   ├── pagos/                    # P10
│   │   ├── personal/                 # P11: fisioterapeutas, horarios, ausencias
│   │   ├── catalogos/                # P12
│   │   ├── usuarios/                 # P13
│   │   └── reportes/                 # P14
│   └── l10n/                         # app_es.arb
├── test/
│   ├── unit/                         # lógica de dominio (estados, cálculo de fin/buffer)
│   ├── widget/
│   └── fixtures/                     # JSON de ejemplo de la API
├── integration_test/
├── analysis_options.yaml
└── pubspec.yaml
```

### Ejemplo de una feature (`citas`)
```
features/citas/
├── data/
│   ├── citas_api.dart              # llamadas dio a /citas
│   ├── dtos/cita_dto.dart          # @freezed + fromJson
│   └── citas_repository_impl.dart
├── domain/
│   ├── cita.dart                   # entidad inmutable
│   ├── estado_cita.dart            # enum + transiciones permitidas (RN-10)
│   ├── modalidad.dart
│   └── citas_repository.dart       # interfaz abstracta
└── presentation/
    ├── nueva_cita/
    │   ├── nueva_cita_page.dart    # wizard 4 pasos
    │   └── nueva_cita_controller.dart
    ├── detalle_cita_page.dart
    └── widgets/cita_tile.dart
```

## Reglas
1. Los widgets **no** llaman a `dio` directo: Widget → Controller (Riverpod) → Repository → API.
2. Las entidades de dominio son inmutables (`freezed`).
3. La validación definitiva la hace siempre el backend; la app valida solo para la UX (campos obligatorios, rangos).
4. Las fechas se reciben en UTC y se convierten a `America/Guatemala` solo al mostrarlas.
5. Los tokens se guardan en `flutter_secure_storage`; nunca en `SharedPreferences`.
6. Cada pantalla maneja los 4 estados: cargando, vacío, error (con reintentar) y datos.

## Entornos
`--dart-define=API_BASE_URL=https://api.dev.fisioagenda...` para cambiar de dev a prod sin tocar el código.

```powershell
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000/api/v1
```
