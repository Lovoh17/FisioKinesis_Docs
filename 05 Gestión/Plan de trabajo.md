---
tags: [gestion, plan, sprints, rubrica]
version: 1.0
inicio: 2026-12-07
---

# Plan de trabajo

Volver a [[00 Inicio]] · Módulos: [[Módulos del sistema]] · Cronograma visual: [[Roadmap]] · Riesgos: [[Riesgos]]

## 1. Enfoque
- **Metodología:** Scrum ligero, con sprints de **2 semanas** (el Sprint 0 dura 1 semana).
- **Orden de construcción:** primero los cimientos (BD, auth, catálogos), luego el **motor de disponibilidad**, que es el corazón del sistema, y después las dos caras que lo usan (calendario de la clínica y portal del paciente).
- **Cada sprint termina con algo que se puede demostrar** (demo de 10 min al equipo, o a la clínica si es posible).
- **Stack:** Laravel 13 + SQLite (`Backend/`), Flutter (`Frontend/`), documentación en este vault.

## 2. Dependencias entre módulos
```mermaid
flowchart LR
    BD[(BD v0.2 +<br/>migraciones)] --> M01[M01 Auth]
    M01 --> M02[M02 Usuarios/roles]
    BD --> M12[M12 Catálogos<br/>precios · tarifas]
    M02 --> M05[M05 Horarios<br/>descansos · ausencias]
    M12 --> M05
    M02 --> M06[M06 Pacientes]
    M05 --> DISP{{Motor de<br/>disponibilidad}}
    M06 --> DISP
    DISP --> M04[M04 Calendario<br/>clínica]
    DISP --> M09[M09 Reserva<br/>portal]
    M09 --> M10[M10 Pago<br/>simulado]
    M12 --> M08[M08 Caja/órdenes]
    M10 --> M08
    M04 --> M07[M07 Atención]
    M07 --> M03[M03 Dashboard]
    M08 --> M03
    M04 --> M13[M13 Notificaciones]
    M09 --> M13
    M03 --> M11[M11 Reportes]
    M14[M14 Auditoría] -. transversal .- M04 & M06 & M08
```

## 3. Equipo y responsabilidades
Tres integrantes. Cada uno es **dueño** de un área, pero todos tocan todo: cada PR lo revisa otro integrante.

| Rol | Responsable | Dueño de | Apoya en |
|---|---|---|---|
| **A · Backend y BD** | *(asignar)* | Migraciones, modelos, motor de disponibilidad, API, jobs, pruebas de backend | Revisión de PRs de Flutter que consumen la API |
| **B · Flutter clínica** | *(asignar)* | Login, dashboard, calendario, horarios, pacientes, atención, caja | Endpoints de reportes |
| **C · Flutter portal + QA + Docs** | *(asignar)* | Portal del paciente, checkout simulado, notificaciones en la app, pruebas E2E, vault y bitácora | Seeders, datos de prueba |
| **Scrum master (rotativo)** | Cambia cada sprint | Dirige la daily, actualiza la bitácora y el tablero | — |

## 4. Plan por sprints

> [!success] Avance al 01/12/2026
> El **backend de S1 a S6** quedó implementado y probado en un día de trabajo intensivo (57 endpoints, 75 pruebas): auth, usuarios, catálogos, horarios con descansos, pacientes, motor de disponibilidad, calendario, citas, portal con pago simulado, atención clínica, caja y dashboard. Falta **todo el Frontend Flutter** (el SDK no está instalado), notificaciones por correo (M13), reportes exportables (M11) y los extras S. Ver [[Pruebas automatizadas]].
| Sprint | Fechas (tent.) | Objetivo | Módulos |
|---|---|---|---|
| **S0** | 07–13 dic | Preparar el terreno y validar con la clínica | — |
| **S1** | 14–27 dic | Entrar al sistema con roles | M01, M02 |
| **S2** | 28 dic – 10 ene | Configurar la clínica y registrar pacientes | M12, M05, M06 |
| **S3** | 11–24 ene | **Agendar sin choques desde la clínica** | Motor de disponibilidad, M04 |
| **S4** | 25 ene – 7 feb | **El paciente reserva y paga (simulado)** | M09, M10 |
| **S5** | 8–21 feb | Atender y cobrar | M07, M08 |
| **S6** | 22 feb – 7 mar | Ver el negocio y avisar al paciente | M03, M13, M14 |
| **S7** | 8–21 mar | Pulir, medir y entregar | M11, extras, QA, despliegue |

> Si la fecha de entrega es antes, el **camino mínimo** es S0 → S4 + M07 básico + M03 básico (prioridades **M** solamente). Ver [[Riesgos]] R03.

### S0 · Preparación (1 semana)
- [ ] Entrevista con la clínica usando [[Preguntas abiertas]]; cerrar los pendientes de [[Validación de requerimientos]]
- [ ] Instalar Flutter SDK en los equipos; crear `Frontend/` con `flutter create`
- [ ] Inicializar Git y el repositorio remoto (GitHub), ramas `main` y `develop`, tablero (GitHub Projects)
- [x] Migraciones v0.2 ejecutadas y verificadas en SQLite (`php artisan migrate:fresh --seed`)
- [ ] Definir la paleta y los componentes base (Material 3)
- **Entregable:** repo funcionando en los 3 equipos, BD creada, requerimientos validados

### S1 · Autenticación y usuarios — M01, M02
| Backend | Frontend |
|---|---|
| Migraciones: personas, contactos, usuarios, usuario_rol, roles, tipos_documento, geografía | Estructura feature-first, tema, `go_router` con guards por rol |
| Modelo `Usuario` como modelo de auth (`$table = 'usuarios'`) | Pantalla de login (clínica y portal) |
| `POST /auth/login`, `/refresh`, `/logout`, `/registro` (paciente), verificación de correo, recuperación | Registro del paciente con consentimientos |
| Middleware/Policies por rol; bloqueo tras 5 intentos | Interceptor dio: Bearer + refresh automático |
| CRUD de usuarios (admin): crear fisio/recepción con su persona | Pantalla de usuarios (admin) |
| Pruebas: login OK/fallido, refresh, permisos | Pruebas de widget del login |
- **Demo:** admin crea un fisio → el fisio entra y ve su shell; un paciente se registra en el portal.

### S2 · Configuración, horarios y pacientes — M12, M05, M06
| Backend | Frontend |
|---|---|
| Migraciones: catálogos, servicios, servicio_modalidad, precios, tarifas, fisioterapeutas, horarios, descansos, ausencias, bloqueos, feriados, horarios_clinica | Pantallas de catálogos, precios con vigencia y tarifas por fisio |
| Validaciones RN-19/RN-20 (descansos dentro del bloque, sin traslapes, dentro del horario de la clínica) | **Editor semanal de horarios con descansos** (copiar día, vigencia) |
| Endpoints de pacientes, condiciones, contactos de emergencia, direcciones | Lista y ficha del paciente (pestañas) |
| Seeders de `seed.sql` + datos falsos (factories) | Ausencias y feriados |
- **Demo:** se configura el horario de la Lic. Ana con almuerzo y una ausencia; se registra un paciente con alergias.

### S3 · Motor de disponibilidad + calendario — núcleo
| Backend | Frontend |
|---|---|
| `DisponibilidadService`: las 8 validaciones de [[Esquema de base de datos#Consulta de disponibilidad (resumen)]] | **Calendario día/semana** por horas (15 min), columnas por fisio |
| `GET /disponibilidad` (horarios libres) | Capas: fuera de horario, descanso, ausencia, libre, citas por estado |
| `CitaService`: crear, reprogramar, cancelar, confirmar, check-in, no-show, con `lockForUpdate()` y `cita_historial` | Clic en un hueco → nueva cita; **arrastrar → reprogramar** |
| Máquina de estados desde `transiciones_estado_cita` | Detalle de cita con acciones de estado |
| **Prueba de concurrencia:** 50 reservas simultáneas → 0 traslapes | Pruebas de widget del calendario |
- **Demo:** recepción agenda; intenta agendar sobre el almuerzo → rechazado con el motivo; arrastra una cita a otro día.

### S4 · Portal de reservas + pago simulado — M09, M10
| Backend | Frontend |
|---|---|
| `POST /portal/reservas`: asignación automática (RN-16), recargo, ventana (RN-17), retención (RN-15) | Flujo de reserva: servicio → modalidad → fisio o cualquiera → fecha → hora → resumen |
| Órdenes y detalles (sesión + recargo), `v_orden_saldo` | Perfil del fisio con recargo visible |
| `PasarelaPagoInterface` + `SimuladorPasarela` (Luhn, tarjetas de prueba, códigos) | **Checkout simulado** con aviso "modo demostración" y cuenta regresiva de 10 min |
| `POST /portal/ordenes/{id}/pagar`; job que expira retenciones cada minuto | Comprobante, "Mis citas", cancelar o reprogramar |
| Pruebas: aprobada, rechazada, fondos insuficientes, expirada, doble pago | Pruebas E2E del flujo completo |
- **Demo:** un paciente elige a la Lic. Ana (+Q50), paga con 4242… y la cita aparece en el calendario de la clínica; otro deja vencer la retención y el horario se libera.

### S5 · Atención clínica + caja — M07, M08
| Backend | Frontend |
|---|---|
| Planes, notas de evolución (EVA, técnicas), adendum, bloqueo a las 48 h | "Mi agenda" del fisio en móvil, pantalla de atención con cronómetro |
| Ejercicios para casa (S) | Plan con progreso y gráfica de la EVA (`fl_chart`) |
| Cobros en recepción, paquetes (compra, consumo, saldo), anulaciones, reembolso simulado | Caja: cobrar orden, vender paquete, saldo del paciente, comprobante PDF |
- **Demo:** el fisio atiende y registra la nota; recepción cobra el saldo y vende un paquete de 10.

### S6 · Dashboard, notificaciones y auditoría — M03, M13, M14
| Backend | Frontend |
|---|---|
| Endpoints de KPIs (ocupación, ingresos, no-shows, alertas) | **Dashboard** por rol con tarjetas y gráficas |
| Correos: confirmación, recordatorios 24 h / 2 h, enlaces de confirmar/cancelar (`cita_tokens`) | Página pública de confirmar/cancelar |
| Scheduler: recordatorios, no-shows automáticos, vencimiento de paquetes | Notificaciones push (S) |
| Auditoría de cambios y de lecturas del expediente | Visor de bitácora (admin) |

### S7 · Reportes, extras y entrega — M11, M15
- Reportes con exportación a Excel y PDF; extras **S** (QR de check-in, lista de espera, encuesta de satisfacción)
- **Pruebas:** usabilidad con 5 usuarios (métrica 3), carga (p95 < 1 s), concurrencia, regresión
- **Despliegue:** VPS con Nginx + HTTPS, Flutter Web, APK para Android; respaldo diario del archivo SQLite
- Documentación final del vault, manual de usuario corto y video demo
- **Entregable final:** sistema desplegado + demo + métricas medidas en [[Métricas de calidad]]

## 5. Recursos necesarios
| Tipo | Recurso | Uso |
|---|---|---|
| Humanos | 3 desarrolladores (≈ 10 h/semana cada uno) | Desarrollo, pruebas, documentación |
| Hardware | 3 laptops (8 GB RAM o más), 1 celular Android para pruebas | Desarrollo y pruebas móviles |
| Software (gratuito) | Flutter SDK, PHP 8.5, Composer, Laravel 13, SQLite (incluido en PHP), VS Code / Android Studio, Git, Obsidian, Postman o Bruno | Desarrollo |
| Servicios | GitHub (repo + Projects), correo SMTP de pruebas (Mailtrap o similar), Firebase (push, plan gratuito) | Colaboración y notificaciones |
| Producción | VPS de 2 GB, dominio, certificado Let's Encrypt | Despliegue |

## 6. Presupuesto estimado
Supuestos: 15 semanas, 3 personas × 10 h/semana = **450 h**. Tarifa de referencia de un desarrollador junior: **USD 8/h** (valor académico para estimar, no es un cobro real).

| Rubro | Cálculo | USD |
|---|---|---|
| Desarrollo (mano de obra estimada) | 450 h × $8 | 3,600.00 |
| VPS (2 GB) | $12/mes × 4 meses | 48.00 |
| Dominio | 1 año | 15.00 |
| Correo transaccional | Plan gratuito en desarrollo | 0.00 |
| Licencias de software | Todo open source | 0.00 |
| Imprevistos (10 %) | sobre el total anterior | 366.30 |
| **Total estimado** | | **≈ 4,029.30** |

Costo mensual de operación después de entregar: ≈ **USD 13/mes** (VPS + dominio prorrateado).

## 7. Plan de comunicación
| Qué | Quién | Cuándo | Canal | Resultado |
|---|---|---|---|---|
| Daily corta (15 min): qué hice, qué haré, qué me bloquea | Equipo | Lun, mié y vie | Grupo de WhatsApp o llamada de Discord | Bloqueos visibles |
| Planificación del sprint | Equipo | Primer día del sprint | Videollamada (1 h) | Tareas en GitHub Projects |
| Demo + retrospectiva | Equipo (+ clínica si se puede) | Último día del sprint | Videollamada (1 h) | Demo grabada + mejoras |
| Revisión de código | Autor + 1 revisor | En cada PR | GitHub | PR aprobado |
| Consultas a la clínica | Responsable C | Cuando haya dudas de reglas | WhatsApp / correo | Respuestas en [[Preguntas abiertas]] |
| Avance al docente | Equipo | Según el calendario del curso | Moodle / presencial | Entregables |
| Bitácora del equipo | Scrum master del sprint | Después de cada reunión | Nota en el vault (`05 Gestión/Bitácora`) | Roles, fechas y acuerdos registrados |

## 8. Definición de "terminado"
- [ ] Cumple el RF y su caso de aceptación
- [ ] Endpoint protegido por rol, validado con FormRequest y con prueba
- [ ] Pantalla con estados de carga, vacío y error
- [ ] Sin advertencias de `flutter analyze` ni errores de `php artisan test`
- [ ] PR revisado por otro integrante
- [ ] Vault actualizado (BD, API o reglas si cambiaron)

## 9. Cobertura de la rúbrica
| Criterio | Pts | Dónde está |
|---|---|---|
| Planteamiento, justificación y objetivos | 10 | [[Problemática]], [[Objetivos y alcance]], [[Clínica Fisiokinesis]] |
| Obtención y documentación de requerimientos | 20 | [[Preguntas abiertas]] (instrumento), [[Requerimientos funcionales]] (62), [[Requerimientos no funcionales]] (18), [[Reglas de negocio]] |
| Validación de requerimientos | 10 | [[Validación de requerimientos]] |
| Diagramas y prototipos | 15 | [[Casos de uso]], [[Flujos]], [[Modelo de datos]], [[Pantallas]] |
| Planificación y gestión del proyecto | 15 | Esta nota + [[Roadmap]] |
| Análisis y gestión de riesgos | 15 | [[Riesgos]] |
| Métricas de calidad | 5 | [[Métricas de calidad]] |
| Orden y claridad | 10 | [[00 Inicio]] (índice del vault) |

> [!warning] Pendiente para la rúbrica
> Los **resultados reales** de las técnicas de obtención (entrevista + cuestionario aplicados a la clínica) y la **bitácora del equipo** tienen que salir de ustedes; no se pueden inventar.
