---
tags: [gestion, pendientes, validacion]
---

# Preguntas abiertas

Volver a [[00 Inicio]]

## Para el equipo
- [x] **Backend:** Laravel → [[Decisiones (ADR)#ADR-002 Tecnología del backend]]
- [ ] ¿Nombre final del sistema? (de trabajo: *FisioAgenda*)
- [ ] ¿Dónde se despliega (VPS, hosting compartido con PHP, local en la clínica)?
- [ ] ¿Qué plataformas son obligatorias en el MVP: Web + Android?

## Para la clínica (guía de entrevista)
### Operación
- [ ] ¿Cuántos fisioterapeutas y recepcionistas hay? ¿Todos trabajan en los dos consultorios?
- [ ] ¿Qué horario tiene la clínica? ¿Cada fisio tiene un horario distinto?
- [ ] ¿Cuánto dura una sesión normal? ¿Varía según el servicio?
- [ ] ¿Cómo agendan hoy (cuaderno, Excel, Google Calendar, WhatsApp)? ¿Qué es lo que más les cuesta?
- [ ] ¿Pasa que se cruzan citas? ¿Con qué frecuencia?

### Domicilio y hospital
- [ ] ¿Cuántas visitas a domicilio u hospital hacen por semana? ¿Qué fisios las cubren?
- [ ] ¿Cuánto tiempo de traslado reservan? ¿Hay zonas a las que no van? *(valida RN-04)*

### Pacientes y asistencia
- [ ] ¿Qué tan seguido faltan los pacientes sin avisar? ¿Mandan recordatorios hoy?
- [ ] ¿Con cuánta anticipación se puede cancelar sin problema? *(valida RN-06)*
- [ ] ¿Qué hacen con un paciente que falta seguido? *(valida RN-08)*
- [ ] ¿Por qué canal prefieren los pacientes recibir recordatorios: WhatsApp, SMS o correo?

### Tratamiento y expediente
- [ ] ¿Cómo registran la evolución del paciente? ¿Usan la escala EVA u otra?
- [ ] ¿Cuántas sesiones suele tener un plan? ¿Quién lo define?
- [ ] ¿Qué datos piden al abrir un expediente? ¿Guardan referencias médicas o radiografías?

### Cobros
- [ ] ¿Cobran por sesión o por paquete? ¿Los paquetes vencen?
- [ ] ¿Qué métodos de pago aceptan? ¿Trabajan con aseguradoras?
- [ ] ¿Necesitan factura electrónica (FEL) desde el sistema o se sigue haciendo aparte?

### Reportes
- [ ] ¿Qué números quieren ver cada semana o mes?

> Al obtener respuestas: actualizar [[Problemática]], [[Reglas de negocio]] (valores) y [[Requerimientos funcionales]] (prioridades), y quitar la marca de *hipótesis*.
