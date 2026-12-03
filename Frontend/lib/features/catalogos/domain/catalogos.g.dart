// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalogos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ServicioItem _$ServicioItemFromJson(Map<String, dynamic> json) =>
    _ServicioItem(
      id: (json['id'] as num).toInt(),
      nombre: json['nombre'] as String,
      descripcion: json['descripcion'] as String?,
      duracionMin: (json['duracionMin'] as num).toInt(),
      reservableOnline: json['reservableOnline'] as bool? ?? true,
      precios:
          (json['precios'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toDouble()),
          ) ??
          const <String, double>{},
    );

Map<String, dynamic> _$ServicioItemToJson(_ServicioItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nombre': instance.nombre,
      'descripcion': instance.descripcion,
      'duracionMin': instance.duracionMin,
      'reservableOnline': instance.reservableOnline,
      'precios': instance.precios,
    };

_ModalidadItem _$ModalidadItemFromJson(Map<String, dynamic> json) =>
    _ModalidadItem(
      codigo: json['codigo'] as String,
      nombre: json['nombre'] as String,
      bufferMin: (json['bufferMin'] as num).toInt(),
    );

Map<String, dynamic> _$ModalidadItemToJson(_ModalidadItem instance) =>
    <String, dynamic>{
      'codigo': instance.codigo,
      'nombre': instance.nombre,
      'bufferMin': instance.bufferMin,
    };

_ConsultorioItem _$ConsultorioItemFromJson(Map<String, dynamic> json) =>
    _ConsultorioItem(
      id: (json['id'] as num).toInt(),
      codigo: json['codigo'] as String,
      nombre: json['nombre'] as String,
    );

Map<String, dynamic> _$ConsultorioItemToJson(_ConsultorioItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'codigo': instance.codigo,
      'nombre': instance.nombre,
    };

_SimpleCatalogoItem _$SimpleCatalogoItemFromJson(Map<String, dynamic> json) =>
    _SimpleCatalogoItem(
      id: (json['id'] as num).toInt(),
      nombre: json['nombre'] as String,
    );

Map<String, dynamic> _$SimpleCatalogoItemToJson(_SimpleCatalogoItem instance) =>
    <String, dynamic>{'id': instance.id, 'nombre': instance.nombre};

_MetodoPagoItem _$MetodoPagoItemFromJson(Map<String, dynamic> json) =>
    _MetodoPagoItem(
      codigo: json['codigo'] as String,
      nombre: json['nombre'] as String,
      enLinea: json['enLinea'] as bool? ?? false,
    );

Map<String, dynamic> _$MetodoPagoItemToJson(_MetodoPagoItem instance) =>
    <String, dynamic>{
      'codigo': instance.codigo,
      'nombre': instance.nombre,
      'enLinea': instance.enLinea,
    };

_MotivoCancelacionItem _$MotivoCancelacionItemFromJson(
  Map<String, dynamic> json,
) => _MotivoCancelacionItem(
  id: (json['id'] as num).toInt(),
  nombre: json['nombre'] as String,
  aplicaA: json['aplicaA'] as String,
);

Map<String, dynamic> _$MotivoCancelacionItemToJson(
  _MotivoCancelacionItem instance,
) => <String, dynamic>{
  'id': instance.id,
  'nombre': instance.nombre,
  'aplicaA': instance.aplicaA,
};

_FeriadoItem _$FeriadoItemFromJson(Map<String, dynamic> json) => _FeriadoItem(
  fecha: json['fecha'] as String,
  nombre: json['nombre'] as String,
  cierraClinica: json['cierraClinica'] as bool? ?? true,
);

Map<String, dynamic> _$FeriadoItemToJson(_FeriadoItem instance) =>
    <String, dynamic>{
      'fecha': instance.fecha,
      'nombre': instance.nombre,
      'cierraClinica': instance.cierraClinica,
    };

_CatalogosData _$CatalogosDataFromJson(
  Map<String, dynamic> json,
) => _CatalogosData(
  servicios:
      (json['servicios'] as List<dynamic>?)
          ?.map((e) => ServicioItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ServicioItem>[],
  modalidades:
      (json['modalidades'] as List<dynamic>?)
          ?.map((e) => ModalidadItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ModalidadItem>[],
  consultorios:
      (json['consultorios'] as List<dynamic>?)
          ?.map((e) => ConsultorioItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ConsultorioItem>[],
  especialidades:
      (json['especialidades'] as List<dynamic>?)
          ?.map((e) => SimpleCatalogoItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SimpleCatalogoItem>[],
  tecnicas:
      (json['tecnicas'] as List<dynamic>?)
          ?.map((e) => SimpleCatalogoItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SimpleCatalogoItem>[],
  metodosPago:
      (json['metodosPago'] as List<dynamic>?)
          ?.map((e) => MetodoPagoItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <MetodoPagoItem>[],
  motivosCancelacion:
      (json['motivosCancelacion'] as List<dynamic>?)
          ?.map(
            (e) => MotivoCancelacionItem.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <MotivoCancelacionItem>[],
  tiposAusencia:
      (json['tiposAusencia'] as List<dynamic>?)
          ?.map((e) => SimpleCatalogoItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SimpleCatalogoItem>[],
);

Map<String, dynamic> _$CatalogosDataToJson(_CatalogosData instance) =>
    <String, dynamic>{
      'servicios': instance.servicios,
      'modalidades': instance.modalidades,
      'consultorios': instance.consultorios,
      'especialidades': instance.especialidades,
      'tecnicas': instance.tecnicas,
      'metodosPago': instance.metodosPago,
      'motivosCancelacion': instance.motivosCancelacion,
      'tiposAusencia': instance.tiposAusencia,
    };
