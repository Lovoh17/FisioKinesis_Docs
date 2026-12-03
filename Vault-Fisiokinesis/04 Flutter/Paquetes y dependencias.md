---
tags: [flutter, dependencias]
---

# Paquetes y dependencias

Volver a [[00 Inicio]] · [[Estructura del proyecto Flutter]]

> Al crear el proyecto se usa la **última versión estable** de cada paquete (`flutter pub add <paquete>`). Revisar licencia y mantenimiento en pub.dev antes de agregar uno nuevo.

## Base
| Paquete | Para qué |
|---|---|
| `flutter_riverpod`, `riverpod_annotation` | Estado e inyección de dependencias |
| `go_router` | Navegación declarativa con redirects por rol |
| `dio` | Cliente HTTP con interceptores |
| `freezed_annotation`, `json_annotation` | Modelos inmutables y JSON |
| `flutter_secure_storage` | Guardar los tokens de forma segura |
| `intl`, `flutter_localizations` | Español, fechas y moneda (Q) |
| `timezone` | Convertir UTC ↔ America/Guatemala |

## UI / features
| Paquete | Para qué | Nota |
|---|---|---|
| `table_calendar` | Selector de fecha en la agenda | MIT |
| `syncfusion_flutter_calendar` | Vista de agenda día/semana por recurso | Licencia comunitaria gratis con condiciones; si no aplica, construir la vista con un `CustomScrollView` propio |
| `fl_chart` | Gráfica de evolución de la EVA (RF-24) | |
| `file_picker` | Adjuntar archivos al expediente (RF-08) | |
| `pdf`, `printing` | Comprobante interno y reportes en PDF | |
| `url_launcher` | Llamar o abrir WhatsApp del paciente | |
| `firebase_core`, `firebase_messaging` | Notificaciones push | Fase v1.1 |

## Desarrollo
| Paquete | Para qué |
|---|---|
| `build_runner`, `freezed`, `json_serializable`, `riverpod_generator` | Generación de código |
| `flutter_lints` o `very_good_analysis` | Reglas de análisis estático |
| `mocktail` | Mocks en pruebas |

```powershell
dart run build_runner watch --delete-conflicting-outputs
```
