// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'portal_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReservaPortalResult _$ReservaPortalResultFromJson(Map<String, dynamic> json) =>
    _ReservaPortalResult(
      cita: Cita.fromJson(json['cita'] as Map<String, dynamic>),
      orden: Orden.fromJson(json['orden'] as Map<String, dynamic>),
      expiraEn: json['expiraEn'] as String?,
    );

Map<String, dynamic> _$ReservaPortalResultToJson(
  _ReservaPortalResult instance,
) => <String, dynamic>{
  'cita': instance.cita,
  'orden': instance.orden,
  'expiraEn': instance.expiraEn,
};

_MisCitasPortal _$MisCitasPortalFromJson(Map<String, dynamic> json) =>
    _MisCitasPortal(
      proximas:
          (json['proximas'] as List<dynamic>?)
              ?.map((e) => Cita.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Cita>[],
      historial:
          (json['historial'] as List<dynamic>?)
              ?.map((e) => Cita.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Cita>[],
    );

Map<String, dynamic> _$MisCitasPortalToJson(_MisCitasPortal instance) =>
    <String, dynamic>{
      'proximas': instance.proximas,
      'historial': instance.historial,
    };
