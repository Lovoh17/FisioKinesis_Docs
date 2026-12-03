// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paciente.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ContactoPersona _$ContactoPersonaFromJson(Map<String, dynamic> json) =>
    _ContactoPersona(
      tipo: json['tipo'] as String,
      valor: json['valor'] as String,
      esWhatsapp: json['esWhatsapp'] as bool? ?? false,
      esPrincipal: json['esPrincipal'] as bool? ?? false,
    );

Map<String, dynamic> _$ContactoPersonaToJson(_ContactoPersona instance) =>
    <String, dynamic>{
      'tipo': instance.tipo,
      'valor': instance.valor,
      'esWhatsapp': instance.esWhatsapp,
      'esPrincipal': instance.esPrincipal,
    };

_CondicionPaciente _$CondicionPacienteFromJson(Map<String, dynamic> json) =>
    _CondicionPaciente(
      id: (json['id'] as num).toInt(),
      tipo: json['tipo'] as String,
      descripcion: json['descripcion'] as String,
      fecha: json['fecha'] as String?,
    );

Map<String, dynamic> _$CondicionPacienteToJson(_CondicionPaciente instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tipo': instance.tipo,
      'descripcion': instance.descripcion,
      'fecha': instance.fecha,
    };

_ContactoEmergencia _$ContactoEmergenciaFromJson(Map<String, dynamic> json) =>
    _ContactoEmergencia(
      nombre: json['nombre'] as String,
      parentesco: json['parentesco'] as String,
      telefono: json['telefono'] as String,
    );

Map<String, dynamic> _$ContactoEmergenciaToJson(_ContactoEmergencia instance) =>
    <String, dynamic>{
      'nombre': instance.nombre,
      'parentesco': instance.parentesco,
      'telefono': instance.telefono,
    };

_DireccionPaciente _$DireccionPacienteFromJson(Map<String, dynamic> json) =>
    _DireccionPaciente(
      id: (json['id'] as num).toInt(),
      alias: json['alias'] as String?,
      linea1: json['linea1'] as String,
      referencia: json['referencia'] as String?,
      zona: (json['zona'] as num?)?.toInt(),
      municipioId: (json['municipioId'] as num?)?.toInt(),
      esPrincipal: json['esPrincipal'] as bool? ?? false,
    );

Map<String, dynamic> _$DireccionPacienteToJson(_DireccionPaciente instance) =>
    <String, dynamic>{
      'id': instance.id,
      'alias': instance.alias,
      'linea1': instance.linea1,
      'referencia': instance.referencia,
      'zona': instance.zona,
      'municipioId': instance.municipioId,
      'esPrincipal': instance.esPrincipal,
    };

_CitaResumenPaciente _$CitaResumenPacienteFromJson(Map<String, dynamic> json) =>
    _CitaResumenPaciente(
      id: (json['id'] as num).toInt(),
      inicio: json['inicio'] as String,
      estado: json['estado'] as String,
      servicio: json['servicio'] as String,
      fisioterapeuta: json['fisioterapeuta'] as String,
    );

Map<String, dynamic> _$CitaResumenPacienteToJson(
  _CitaResumenPaciente instance,
) => <String, dynamic>{
  'id': instance.id,
  'inicio': instance.inicio,
  'estado': instance.estado,
  'servicio': instance.servicio,
  'fisioterapeuta': instance.fisioterapeuta,
};

_Paciente _$PacienteFromJson(Map<String, dynamic> json) => _Paciente(
  id: (json['id'] as num).toInt(),
  personaId: (json['personaId'] as num).toInt(),
  codigoExpediente: json['codigoExpediente'] as String,
  nombres: json['nombres'] as String,
  apellidos: json['apellidos'] as String,
  fechaNacimiento: json['fechaNacimiento'] as String?,
  sexo: json['sexo'] as String?,
  tipoDocumento: json['tipoDocumento'] as String?,
  numeroDocumento: json['numeroDocumento'] as String?,
  origen: json['origen'] as String?,
  activo: json['activo'] as bool? ?? true,
  contactos:
      (json['contactos'] as List<dynamic>?)
          ?.map((e) => ContactoPersona.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ContactoPersona>[],
  noShows90d: (json['noShows90d'] as num?)?.toInt() ?? 0,
  alertaInasistencia: json['alertaInasistencia'] as bool? ?? false,
  medicoReferente: json['medicoReferente'] as String?,
  diagnosticoReferencia: json['diagnosticoReferencia'] as String?,
  observaciones: json['observaciones'] as String?,
  condiciones:
      (json['condiciones'] as List<dynamic>?)
          ?.map((e) => CondicionPaciente.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CondicionPaciente>[],
  contactosEmergencia:
      (json['contactosEmergencia'] as List<dynamic>?)
          ?.map((e) => ContactoEmergencia.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ContactoEmergencia>[],
  direcciones:
      (json['direcciones'] as List<dynamic>?)
          ?.map((e) => DireccionPaciente.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <DireccionPaciente>[],
  citas:
      (json['citas'] as List<dynamic>?)
          ?.map((e) => CitaResumenPaciente.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CitaResumenPaciente>[],
);

Map<String, dynamic> _$PacienteToJson(_Paciente instance) => <String, dynamic>{
  'id': instance.id,
  'personaId': instance.personaId,
  'codigoExpediente': instance.codigoExpediente,
  'nombres': instance.nombres,
  'apellidos': instance.apellidos,
  'fechaNacimiento': instance.fechaNacimiento,
  'sexo': instance.sexo,
  'tipoDocumento': instance.tipoDocumento,
  'numeroDocumento': instance.numeroDocumento,
  'origen': instance.origen,
  'activo': instance.activo,
  'contactos': instance.contactos,
  'noShows90d': instance.noShows90d,
  'alertaInasistencia': instance.alertaInasistencia,
  'medicoReferente': instance.medicoReferente,
  'diagnosticoReferencia': instance.diagnosticoReferencia,
  'observaciones': instance.observaciones,
  'condiciones': instance.condiciones,
  'contactosEmergencia': instance.contactosEmergencia,
  'direcciones': instance.direcciones,
  'citas': instance.citas,
};
