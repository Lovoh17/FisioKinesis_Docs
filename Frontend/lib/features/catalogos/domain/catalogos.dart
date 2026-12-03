import 'package:freezed_annotation/freezed_annotation.dart';

part 'catalogos.freezed.dart';
part 'catalogos.g.dart';

@freezed
abstract class ServicioItem with _$ServicioItem {
  const factory ServicioItem({
    required int id,
    required String nombre,
    String? descripcion,
    required int duracionMin,
    @Default(true) bool reservableOnline,
    @Default(<String, double>{}) Map<String, double> precios,
  }) = _ServicioItem;

  factory ServicioItem.fromJson(Map<String, dynamic> json) =>
      _$ServicioItemFromJson(json);
}

@freezed
abstract class ModalidadItem with _$ModalidadItem {
  const factory ModalidadItem({
    required String codigo,
    required String nombre,
    required int bufferMin,
  }) = _ModalidadItem;

  factory ModalidadItem.fromJson(Map<String, dynamic> json) =>
      _$ModalidadItemFromJson(json);
}

@freezed
abstract class ConsultorioItem with _$ConsultorioItem {
  const factory ConsultorioItem({
    required int id,
    required String codigo,
    required String nombre,
  }) = _ConsultorioItem;

  factory ConsultorioItem.fromJson(Map<String, dynamic> json) =>
      _$ConsultorioItemFromJson(json);
}

@freezed
abstract class SimpleCatalogoItem with _$SimpleCatalogoItem {
  const factory SimpleCatalogoItem({
    required int id,
    required String nombre,
  }) = _SimpleCatalogoItem;

  factory SimpleCatalogoItem.fromJson(Map<String, dynamic> json) =>
      _$SimpleCatalogoItemFromJson(json);
}

@freezed
abstract class MetodoPagoItem with _$MetodoPagoItem {
  const factory MetodoPagoItem({
    required String codigo,
    required String nombre,
    @Default(false) bool enLinea,
  }) = _MetodoPagoItem;

  factory MetodoPagoItem.fromJson(Map<String, dynamic> json) =>
      _$MetodoPagoItemFromJson(json);
}

@freezed
abstract class MotivoCancelacionItem with _$MotivoCancelacionItem {
  const factory MotivoCancelacionItem({
    required int id,
    required String nombre,
    required String aplicaA,
  }) = _MotivoCancelacionItem;

  factory MotivoCancelacionItem.fromJson(Map<String, dynamic> json) =>
      _$MotivoCancelacionItemFromJson(json);
}

@freezed
abstract class FeriadoItem with _$FeriadoItem {
  const factory FeriadoItem({
    required String fecha,
    required String nombre,
    @Default(true) bool cierraClinica,
  }) = _FeriadoItem;

  factory FeriadoItem.fromJson(Map<String, dynamic> json) =>
      _$FeriadoItemFromJson(json);
}

@freezed
abstract class CatalogosData with _$CatalogosData {
  const factory CatalogosData({
    @Default(<ServicioItem>[]) List<ServicioItem> servicios,
    @Default(<ModalidadItem>[]) List<ModalidadItem> modalidades,
    @Default(<ConsultorioItem>[]) List<ConsultorioItem> consultorios,
    @Default(<SimpleCatalogoItem>[]) List<SimpleCatalogoItem> especialidades,
    @Default(<SimpleCatalogoItem>[]) List<SimpleCatalogoItem> tecnicas,
    @Default(<MetodoPagoItem>[]) List<MetodoPagoItem> metodosPago,
    @Default(<MotivoCancelacionItem>[]) List<MotivoCancelacionItem> motivosCancelacion,
    @Default(<SimpleCatalogoItem>[]) List<SimpleCatalogoItem> tiposAusencia,
  }) = _CatalogosData;

  factory CatalogosData.fromJson(Map<String, dynamic> json) =>
      _$CatalogosDataFromJson(json);
}
