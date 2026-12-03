// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fisioterapeuta.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FisioterapeutaItem _$FisioterapeutaItemFromJson(Map<String, dynamic> json) =>
    _FisioterapeutaItem(
      id: (json['id'] as num).toInt(),
      nombre: json['nombre'] as String,
      biografia: json['biografia'] as String?,
      fotoUrl: json['fotoUrl'] as String?,
      color: json['color'] as String?,
      atiendeDomicilio: json['atiendeDomicilio'] as bool? ?? false,
      aceptaReservaOnline: json['aceptaReservaOnline'] as bool? ?? true,
      activo: json['activo'] as bool? ?? true,
      especialidades:
          (json['especialidades'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      servicios:
          (json['servicios'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const <int>[],
      recargoEleccion: (json['recargoEleccion'] as num?)?.toDouble() ?? 0,
    );

Map<String, dynamic> _$FisioterapeutaItemToJson(_FisioterapeutaItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nombre': instance.nombre,
      'biografia': instance.biografia,
      'fotoUrl': instance.fotoUrl,
      'color': instance.color,
      'atiendeDomicilio': instance.atiendeDomicilio,
      'aceptaReservaOnline': instance.aceptaReservaOnline,
      'activo': instance.activo,
      'especialidades': instance.especialidades,
      'servicios': instance.servicios,
      'recargoEleccion': instance.recargoEleccion,
    };

_DescansoItem _$DescansoItemFromJson(Map<String, dynamic> json) =>
    _DescansoItem(
      horaInicio: json['horaInicio'] as String,
      horaFin: json['horaFin'] as String,
      descripcion: json['descripcion'] as String?,
    );

Map<String, dynamic> _$DescansoItemToJson(_DescansoItem instance) =>
    <String, dynamic>{
      'horaInicio': instance.horaInicio,
      'horaFin': instance.horaFin,
      'descripcion': instance.descripcion,
    };

_BloqueHorarioItem _$BloqueHorarioItemFromJson(Map<String, dynamic> json) =>
    _BloqueHorarioItem(
      diaSemana: (json['diaSemana'] as num).toInt(),
      horaInicio: json['horaInicio'] as String,
      horaFin: json['horaFin'] as String,
      descansos:
          (json['descansos'] as List<dynamic>?)
              ?.map((e) => DescansoItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <DescansoItem>[],
    );

Map<String, dynamic> _$BloqueHorarioItemToJson(_BloqueHorarioItem instance) =>
    <String, dynamic>{
      'diaSemana': instance.diaSemana,
      'horaInicio': instance.horaInicio,
      'horaFin': instance.horaFin,
      'descansos': instance.descansos,
    };

_AusenciaItem _$AusenciaItemFromJson(Map<String, dynamic> json) =>
    _AusenciaItem(
      id: (json['id'] as num).toInt(),
      fisioterapeutaId: (json['fisioterapeutaId'] as num).toInt(),
      tipoAusenciaId: (json['tipoAusenciaId'] as num).toInt(),
      inicio: json['inicio'] as String,
      fin: json['fin'] as String,
      motivo: json['motivo'] as String?,
      estado: json['estado'] as String,
    );

Map<String, dynamic> _$AusenciaItemToJson(_AusenciaItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fisioterapeutaId': instance.fisioterapeutaId,
      'tipoAusenciaId': instance.tipoAusenciaId,
      'inicio': instance.inicio,
      'fin': instance.fin,
      'motivo': instance.motivo,
      'estado': instance.estado,
    };
