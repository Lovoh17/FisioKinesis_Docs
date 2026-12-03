---
tags: [moc, fisiokinesis]
actualizado: 2026-11-30 (v0.2)
---

# FisioAgenda — Sistema de Gestión de Citas y Atención

> Sistema para la clínica de fisioterapia **Fisiokinesis** (Ciudad de Guatemala) que reemplaza la agenda manual por teléfono/WhatsApp con una app que gestiona pacientes, fisioterapeutas, horarios, citas, planes de tratamiento por sesiones y seguimiento de la atención.

**Stack:** Flutter / Dart (app) · API REST en **Laravel 13** · **SQLite** (vía PHP)
**Repo:** monorepo con `Frontend/` (Flutter) y `Backend/` (API + `database/`) → [[Arquitectura#Estructura del repositorio]]
**Nombre de trabajo:** *FisioAgenda* (cambiar si el equipo prefiere otro)

---

## 🗺️ Mapa del vault

### 01 · Contexto
- [[Clínica Fisiokinesis]] — investigación de la clínica
- [[Problemática]] — qué duele hoy y a quién
- [[Objetivos y alcance]] — qué hace y qué NO hace el sistema
- [[Glosario]]

### 02 · Requerimientos
- [[Módulos del sistema]] — clínica, portal, pago simulado, extras
- [[Actores y roles]]
- [[Requerimientos funcionales]]
- [[Requerimientos no funcionales]]
- [[Reglas de negocio]]
- [[Casos de uso]]
- [[Validación de requerimientos]] — matriz y correcciones

### 03 · Diseño
- [[Arquitectura]]
- [[Estructura del Backend Laravel]]
- [[Análisis crítico del modelo v0.1]] — normalización
- [[Modelo de datos]] — diagrama ER v0.2
- [[Esquema de base de datos]] — 61 tablas + 7 vistas
- [[API REST]] — endpoints
- [[Flujos]] — diagramas de actividad
- [[Pantallas]] — inventario de pantallas y bocetos

### 04 · Flutter
- [[Guía de arranque del Frontend]] — **empezar aquí** para construir la app (entorno, cuentas demo, contrato real de la API, orden de trabajo)
- [[Estructura del proyecto Flutter]]
- [[Paquetes y dependencias]]
- [[Convenciones de código]]

### 05 · Gestión
- [[Avance del proyecto]] — **qué está hecho, % de avance y cómo usarlo en la red**
- [[Plan de trabajo]] — sprints, tareas, equipo, presupuesto, comunicación
- [[Roadmap]] — cronograma e hitos
- [[Métricas de calidad]]
- [[Pruebas automatizadas]] — 75 pruebas, qué cubren y qué defectos encontraron
- [[Decisiones (ADR)]]
- [[Riesgos]]
- [[Preguntas abiertas]] — lo que hay que confirmar con la clínica

---

## Estado actual
> **Avance: ≈ 92 % de los 62 RF · 100 % del MVP** → [[Avance del proyecto]]. En la red local: app `http://192.168.1.88:5555`, API `http://192.168.1.88:8000`, tiempo real (Reverb) `:8080`.

| Área | Estado |
|---|---|
| Investigación de la clínica | ✅ preliminar (solo fuentes públicas) |
| Requerimientos | 🟡 v0.2: 62 RF, 18 RNF, 22 reglas; validación interna hecha, **falta validar con la clínica** |
| Diseño de BD | ✅ v0.2 normalizada (3FN) **migrada y verificada en SQLite** (61 tablas, 7 vistas, 36 CHECK) |
| Backend | ✅ **API funcionando**: 57 endpoints en 10 módulos (auth, usuarios, catálogos, horarios, pacientes, agenda, atención, caja, dashboard, portal + pago simulado) · **75 pruebas en verde** → [[Pruebas automatizadas]] |
| App Flutter | 🟡 19 pantallas funcionando (clínica, fisio y portal con pago simulado) · diseño con la paleta de Fisiokinesis · agenda en grilla horaria con huecos libres para agendar · 14 pruebas en verde · faltan reportes exportables → [[Guía de arranque del Frontend]] |
| Plan de trabajo | ✅ 8 sprints (07/12/2026 → 21/03/2027) |

> [!warning] Hipótesis
> Todo lo que viene de la investigación pública está marcado como **hipótesis** hasta confirmarlo con la clínica. Ver [[Preguntas abiertas]].
