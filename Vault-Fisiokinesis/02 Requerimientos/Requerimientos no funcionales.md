---
tags: [requerimientos, rnf]
version: 0.1
---

# Requerimientos no funcionales

Volver a [[00 Inicio]] · Clasificación basada en ISO/IEC 25010

| ID | Categoría | Requerimiento | Métrica / criterio de aceptación | Prioridad |
|---|---|---|---|---|
| RNF-01 | Rendimiento | Las consultas de agenda y búsqueda responden rápido. | p95 < 1 s con 10 usuarios concurrentes y 50,000 citas en la BD | M |
| RNF-02 | Rendimiento | La validación de disponibilidad al crear una cita es inmediata. | < 500 ms por validación | M |
| RNF-03 | Disponibilidad | El sistema está disponible en horario de la clínica. | ≥ 99 % de lunes a sábado, de 6:00 a 21:00 | M |
| RNF-04 | Seguridad | Las contraseñas se guardan con hash seguro. | bcrypt/argon2, costo ≥ 10; nunca en texto plano | M |
| RNF-05 | Seguridad | Toda la comunicación va cifrada. | HTTPS/TLS 1.2+ obligatorio; la API rechaza HTTP | M |
| RNF-06 | Seguridad | Control de acceso por rol en el backend, no solo en la UI. | 100 % de endpoints protegidos según [[Actores y roles#Matriz de permisos (RBAC)]] | M |
| RNF-07 | Seguridad | Las sesiones expiran. | Access token de 15 min, refresh token de 7 días, revocable | M |
| RNF-08 | Privacidad | Los datos clínicos solo los ven los roles autorizados, y cada acceso a un expediente queda registrado. | Bitácora de lectura del expediente | M |
| RNF-09 | Confiabilidad | Respaldos automáticos de la BD. | Respaldo diario, retención de 30 días, restauración probada cada mes | M |
| RNF-10 | Integridad | No puede haber dos citas traslapadas para el mismo recurso, aun con concurrencia. | Validación transaccional en la BD (ver [[Esquema de base de datos]]) | M |
| RNF-11 | Usabilidad | La recepción agenda una cita rápido. | ≤ 60 s y ≤ 5 pasos para un paciente existente | M |
| RNF-12 | Usabilidad | La interfaz está en español y usa formatos locales. | Fechas dd/MM/yyyy, hora de 12 h con a. m./p. m., moneda GTQ (Q) | M |
| RNF-13 | Portabilidad | Un solo código base para varias plataformas. | Flutter: Android + Web (recepción); iOS opcional | M |
| RNF-14 | Compatibilidad | Funciona en los equipos de la clínica. | Chrome/Edge últimos 2; Android 8+ | M |
| RNF-15 | Mantenibilidad | Código organizado y probado. | Arquitectura por features; cobertura de pruebas ≥ 60 % en la lógica de dominio | S |
| RNF-16 | Escalabilidad | Soporta crecimiento. | Hasta 3 sedes y 30 usuarios sin rediseño | C |
| RNF-17 | Zona horaria | Las fechas se guardan de forma consistente. | Se guardan en UTC y se muestran en America/Guatemala (UTC−6, sin horario de verano) | M |
| RNF-18 | Accesibilidad | Legible y operable. | Contraste WCAG AA; tamaño de texto escalable | S |

## Seguridad
- Principio de mínimo privilegio (ver RBAC).
- Validar entradas en el backend; consultas parametrizadas (evitar inyección SQL).
- Bloqueo temporal tras 5 intentos fallidos de login.
- Los datos de salud son sensibles: no guardar datos clínicos en el almacenamiento local del dispositivo sin cifrar.
