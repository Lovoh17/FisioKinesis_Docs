import 'package:freezed_annotation/freezed_annotation.dart';

part 'fisioterapeuta.freezed.dart';
part 'fisioterapeuta.g.dart';

@freezed
abstract class FisioterapeutaItem with _$FisioterapeutaItem {
  const factory FisioterapeutaItem({
    required int id,
    required String nombre,
    String? biografia,
    String? fotoUrl,
    String? color,
    @Default(false) bool atiendeDomicilio,
    @Default(true) bool aceptaReservaOnline,
    @Default(true) bool activo,
    @Default(<String>[]) List<String> especialidades,
    @Default(<int>[]) List<int> servicios,
    @Default(0) double recargoEleccion,
  }) = _FisioterapeutaItem;

  factory FisioterapeutaItem.fromJson(Map<String, dynamic> json) =>
      _$FisioterapeutaItemFromJson(json);
}

@freezed
abstract class DescansoItem with _$DescansoItem {
  const factory DescansoItem({
    required String horaInicio,
    required String horaFin,
    String? descripcion,
  }) = _DescansoItem;

  factory DescansoItem.fromJson(Map<String, dynamic> json) =>
      _$DescansoItemFromJson(json);
}

@freezed
abstract class BloqueHorarioItem with _$BloqueHorarioItem {
  const factory BloqueHorarioItem({
    required int diaSemana,
    required String horaInicio,
    required String horaFin,
    @Default(<DescansoItem>[]) List<DescansoItem> descansos,
  }) = _BloqueHorarioItem;

  factory BloqueHorarioItem.fromJson(Map<String, dynamic> json) =>
      _$BloqueHorarioItemFromJson(json);
}

@freezed
abstract class AusenciaItem with _$AusenciaItem {
  const factory AusenciaItem({
    required int id,
    required int fisioterapeutaId,
    required int tipoAusenciaId,
    required String inicio,
    required String fin,
    String? motivo,
    required String estado,
  }) = _AusenciaItem;

  factory AusenciaItem.fromJson(Map<String, dynamic> json) =>
      _$AusenciaItemFromJson(json);
}
