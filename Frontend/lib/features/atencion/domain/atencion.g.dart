// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'atencion.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AdendumItem _$AdendumItemFromJson(Map<String, dynamic> json) => _AdendumItem(
  texto: json['texto'] as String,
  autorId: (json['autorId'] as num).toInt(),
  fecha: json['fecha'] as String,
);

Map<String, dynamic> _$AdendumItemToJson(_AdendumItem instance) =>
    <String, dynamic>{
      'texto': instance.texto,
      'autorId': instance.autorId,
      'fecha': instance.fecha,
    };

_NotaEvolucion _$NotaEvolucionFromJson(Map<String, dynamic> json) =>
    _NotaEvolucion(
      id: (json['id'] as num).toInt(),
      citaId: (json['citaId'] as num).toInt(),
      evaInicial: (json['evaInicial'] as num?)?.toInt(),
      evaFinal: (json['evaFinal'] as num?)?.toInt(),
      observaciones: json['observaciones'] as String?,
      indicaciones: json['indicaciones'] as String?,
      tecnicas:
          (json['tecnicas'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      adendums:
          (json['adendums'] as List<dynamic>?)
              ?.map((e) => AdendumItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AdendumItem>[],
      creadaEn: json['creadaEn'] as String?,
    );

Map<String, dynamic> _$NotaEvolucionToJson(_NotaEvolucion instance) =>
    <String, dynamic>{
      'id': instance.id,
      'citaId': instance.citaId,
      'evaInicial': instance.evaInicial,
      'evaFinal': instance.evaFinal,
      'observaciones': instance.observaciones,
      'indicaciones': instance.indicaciones,
      'tecnicas': instance.tecnicas,
      'adendums': instance.adendums,
      'creadaEn': instance.creadaEn,
    };

_EvolucionEvaPunto _$EvolucionEvaPuntoFromJson(Map<String, dynamic> json) =>
    _EvolucionEvaPunto(
      citaId: (json['citaId'] as num).toInt(),
      fecha: json['fecha'] as String,
      evaInicial: (json['evaInicial'] as num?)?.toInt(),
      evaFinal: (json['evaFinal'] as num?)?.toInt(),
    );

Map<String, dynamic> _$EvolucionEvaPuntoToJson(_EvolucionEvaPunto instance) =>
    <String, dynamic>{
      'citaId': instance.citaId,
      'fecha': instance.fecha,
      'evaInicial': instance.evaInicial,
      'evaFinal': instance.evaFinal,
    };

_PlanTratamiento _$PlanTratamientoFromJson(Map<String, dynamic> json) =>
    _PlanTratamiento(
      id: (json['id'] as num).toInt(),
      pacienteId: (json['pacienteId'] as num).toInt(),
      fisioterapeutaId: (json['fisioterapeutaId'] as num).toInt(),
      diagnostico: json['diagnostico'] as String,
      objetivo: json['objetivo'] as String?,
      estado: json['estado'] as String,
      fechaInicio: json['fechaInicio'] as String?,
      fechaCierre: json['fechaCierre'] as String?,
      sesionesPrescritas: (json['sesionesPrescritas'] as num).toInt(),
      sesionesRealizadas: (json['sesionesRealizadas'] as num).toInt(),
      sesionesRestantes: (json['sesionesRestantes'] as num).toInt(),
      ultimaSesion: json['ultimaSesion'] as String?,
      alcanzoPrescritas: json['alcanzoPrescritas'] as bool? ?? false,
      evolucion:
          (json['evolucion'] as List<dynamic>?)
              ?.map(
                (e) => EvolucionEvaPunto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <EvolucionEvaPunto>[],
    );

Map<String, dynamic> _$PlanTratamientoToJson(_PlanTratamiento instance) =>
    <String, dynamic>{
      'id': instance.id,
      'pacienteId': instance.pacienteId,
      'fisioterapeutaId': instance.fisioterapeutaId,
      'diagnostico': instance.diagnostico,
      'objetivo': instance.objetivo,
      'estado': instance.estado,
      'fechaInicio': instance.fechaInicio,
      'fechaCierre': instance.fechaCierre,
      'sesionesPrescritas': instance.sesionesPrescritas,
      'sesionesRealizadas': instance.sesionesRealizadas,
      'sesionesRestantes': instance.sesionesRestantes,
      'ultimaSesion': instance.ultimaSesion,
      'alcanzoPrescritas': instance.alcanzoPrescritas,
      'evolucion': instance.evolucion,
    };
