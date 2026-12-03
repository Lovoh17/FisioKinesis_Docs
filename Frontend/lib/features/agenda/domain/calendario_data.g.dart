// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calendario_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CalendarioData _$CalendarioDataFromJson(Map<String, dynamic> json) =>
    _CalendarioData(
      zonaHoraria: json['zonaHoraria'] as String,
      fisioterapeutas:
          (json['fisioterapeutas'] as List<dynamic>?)
              ?.map(
                (e) => FisioterapeutaItem.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <FisioterapeutaItem>[],
      dias:
          (json['dias'] as List<dynamic>?)
              ?.map((e) => CalendarioDia.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <CalendarioDia>[],
      citas:
          (json['citas'] as List<dynamic>?)
              ?.map((e) => Cita.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Cita>[],
    );

Map<String, dynamic> _$CalendarioDataToJson(_CalendarioData instance) =>
    <String, dynamic>{
      'zonaHoraria': instance.zonaHoraria,
      'fisioterapeutas': instance.fisioterapeutas,
      'dias': instance.dias,
      'citas': instance.citas,
    };

_CalendarioDia _$CalendarioDiaFromJson(Map<String, dynamic> json) =>
    _CalendarioDia(
      fecha: json['fecha'] as String,
      feriado: json['feriado'] == null
          ? null
          : CalendarioFeriado.fromJson(json['feriado'] as Map<String, dynamic>),
      fisioterapeutas:
          (json['fisioterapeutas'] as List<dynamic>?)
              ?.map(
                (e) => CalendarioDiaFisio.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <CalendarioDiaFisio>[],
    );

Map<String, dynamic> _$CalendarioDiaToJson(_CalendarioDia instance) =>
    <String, dynamic>{
      'fecha': instance.fecha,
      'feriado': instance.feriado,
      'fisioterapeutas': instance.fisioterapeutas,
    };

_CalendarioFeriado _$CalendarioFeriadoFromJson(Map<String, dynamic> json) =>
    _CalendarioFeriado(
      nombre: json['nombre'] as String,
      cierraClinica: json['cierraClinica'] as bool? ?? true,
    );

Map<String, dynamic> _$CalendarioFeriadoToJson(_CalendarioFeriado instance) =>
    <String, dynamic>{
      'nombre': instance.nombre,
      'cierraClinica': instance.cierraClinica,
    };

_CalendarioDiaFisio _$CalendarioDiaFisioFromJson(Map<String, dynamic> json) =>
    _CalendarioDiaFisio(
      id: (json['id'] as num).toInt(),
      bloques:
          (json['bloques'] as List<dynamic>?)
              ?.map((e) => CalendarioBloque.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <CalendarioBloque>[],
      ausencias:
          (json['ausencias'] as List<dynamic>?)
              ?.map(
                (e) => CalendarioAusencia.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <CalendarioAusencia>[],
    );

Map<String, dynamic> _$CalendarioDiaFisioToJson(_CalendarioDiaFisio instance) =>
    <String, dynamic>{
      'id': instance.id,
      'bloques': instance.bloques,
      'ausencias': instance.ausencias,
    };

_CalendarioBloque _$CalendarioBloqueFromJson(Map<String, dynamic> json) =>
    _CalendarioBloque(
      inicio: json['inicio'] as String,
      fin: json['fin'] as String,
      descansos:
          (json['descansos'] as List<dynamic>?)
              ?.map(
                (e) => CalendarioDescanso.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <CalendarioDescanso>[],
    );

Map<String, dynamic> _$CalendarioBloqueToJson(_CalendarioBloque instance) =>
    <String, dynamic>{
      'inicio': instance.inicio,
      'fin': instance.fin,
      'descansos': instance.descansos,
    };

_CalendarioDescanso _$CalendarioDescansoFromJson(Map<String, dynamic> json) =>
    _CalendarioDescanso(
      inicio: json['inicio'] as String,
      fin: json['fin'] as String,
      descripcion: json['descripcion'] as String?,
    );

Map<String, dynamic> _$CalendarioDescansoToJson(_CalendarioDescanso instance) =>
    <String, dynamic>{
      'inicio': instance.inicio,
      'fin': instance.fin,
      'descripcion': instance.descripcion,
    };

_CalendarioAusencia _$CalendarioAusenciaFromJson(Map<String, dynamic> json) =>
    _CalendarioAusencia(
      inicio: json['inicio'] as String,
      fin: json['fin'] as String,
      motivo: json['motivo'] as String?,
    );

Map<String, dynamic> _$CalendarioAusenciaToJson(_CalendarioAusencia instance) =>
    <String, dynamic>{
      'inicio': instance.inicio,
      'fin': instance.fin,
      'motivo': instance.motivo,
    };
