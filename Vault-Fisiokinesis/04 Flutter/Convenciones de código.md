---
tags: [flutter, convenciones, git]
---

# Convenciones de código

Volver a [[00 Inicio]]

## Nombres
| Ámbito | Convención | Ejemplo |
|---|---|---|
| Archivos Dart | `snake_case.dart` | `nueva_cita_page.dart` |
| Clases / enums | `PascalCase` | `EstadoCita`, `CitasRepository` |
| Variables / métodos | `camelCase` | `sesionesRealizadas` |
| Tablas y columnas de la BD | `snake_case`, tablas en plural | `planes_tratamiento.sesiones_prescritas` |
| JSON de la API | `camelCase` | `sesionesPrescritas` |
| Rutas | kebab-case en español | `/pacientes/:id/plan-tratamiento` |
| Idioma | **Dominio en español** (Cita, Paciente, Plan); términos técnicos en inglés (Repository, Controller, Page) | `PacientesRepository` |

## Git
- Ramas: `main` (estable) · `develop` · `feature/<rf>-descripcion` (ej. `feature/rf13-crear-cita`) · `fix/...`
- Commits estilo *Conventional Commits*: `feat(citas): validar traslape de consultorio`, `fix(auth): refresco de token`, `docs: actualizar modelo de datos`.
- Pull request a `develop` con al menos 1 revisión de un compañero; mencionar los RF que cubre.

## Calidad
- `flutter analyze` sin advertencias antes de hacer merge.
- Pruebas unitarias para toda la lógica de dominio (transiciones de estado, cálculo de buffers, formato de fechas).
- No hacer commit de secretos: `.env`, `google-services.json` de producción y llaves van en `.gitignore`.

## Documentación
- Toda decisión técnica nueva → una entrada en [[Decisiones (ADR)]].
- Si cambia la BD → actualizar [[Esquema de base de datos]] y [[Modelo de datos]] en el mismo PR.
- Si cambia un endpoint → actualizar [[API REST]].
