---
tags: [requerimientos, roles, seguridad]
---

# Actores y roles

Volver a [[00 Inicio]]

## Actores
| Actor | Descripción | Plataforma principal |
|---|---|---|
| **Administrador** | Dueño o gerente de la clínica. Configura catálogos, usuarios y horarios; ve reportes. | Web / escritorio |
| **Recepcionista** | Agenda, reprograma y cancela citas; registra pacientes, pagos y check-in. | Web / escritorio |
| **Fisioterapeuta** | Ve su agenda, atiende, registra notas de evolución y gestiona planes de tratamiento. | Tablet / móvil |
| **Paciente** | Se registra, reserva citas (elige o no a su fisio), paga en línea (simulado) o en la clínica, ve sus citas y ejercicios. | Móvil / web |
| **Sistema (planificador)** | Actor no humano: envía recordatorios, expira retenciones de pago, marca no-shows. | Backend |
| **Simulador de pasarela** | Actor externo simulado que aprueba o rechaza pagos con tarjeta de prueba. | Backend |

## Matriz de permisos (RBAC)
Leyenda: ✅ total · 👁 solo lectura · 🔸 solo lo propio · — sin acceso

| Recurso / acción | Admin | Recepción | Fisio | Paciente |
|---|---|---|---|---|
| Usuarios y roles | ✅ | — | — | — |
| Catálogos (servicios, consultorios, especialidades) | ✅ | 👁 | 👁 | — |
| Horarios y ausencias de fisioterapeutas | ✅ | ✅ | 🔸 solicitar | — |
| Pacientes: datos de contacto | ✅ | ✅ | 👁 | 🔸 |
| Pacientes: antecedentes clínicos | ✅ | — | ✅ | 🔸 👁 |
| Citas: crear / reprogramar / cancelar | ✅ | ✅ | 🔸 | 🔸 reservar / cancelar (política) |
| Pago en línea simulado | — | — | — | 🔸 |
| Tarifas y precios | ✅ | 👁 | — | 👁 (precio público) |
| Dashboard | ✅ completo | ✅ operativo | 🔸 el suyo | — |
| Citas: check-in / no-show | ✅ | ✅ | 🔸 | — |
| Planes de tratamiento | 👁 | 👁 | ✅ | 🔸 👁 |
| Notas de evolución | 👁 | — | ✅ (las suyas; lectura de todas las del paciente) | — |
| Pagos | ✅ | ✅ | — | 🔸 👁 |
| Reportes | ✅ | 👁 operativos | 🔸 los suyos | — |
| Bitácora de auditoría | 👁 | — | — | — |

> [!note] Privacidad
> La recepción **no** ve antecedentes clínicos ni notas de evolución, solo datos administrativos. Ver [[Requerimientos no funcionales#Seguridad]].
