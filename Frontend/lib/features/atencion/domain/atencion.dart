import 'package:freezed_annotation/freezed_annotation.dart';

part 'atencion.freezed.dart';
part 'atencion.g.dart';

@freezed
abstract class AdendumItem with _$AdendumItem {
  const factory AdendumItem({
    required String texto,
    required int autorId,
    required String fecha,
  }) = _AdendumItem;

  factory AdendumItem.fromJson(Map<String, dynamic> json) =>
      _$AdendumItemFromJson(json);
}

@freezed
abstract class NotaEvolucion with _$NotaEvolucion {
  const factory NotaEvolucion({
    required int id,
    required int citaId,
    int? evaInicial,
    int? evaFinal,
    String? observaciones,
    String? indicaciones,
    @Default(<String>[]) List<String> tecnicas,
    @Default(<AdendumItem>[]) List<AdendumItem> adendums,
    String? creadaEn,
  }) = _NotaEvolucion;

  factory NotaEvolucion.fromJson(Map<String, dynamic> json) =>
      _$NotaEvolucionFromJson(json);
}

@freezed
abstract class EvolucionEvaPunto with _$EvolucionEvaPunto {
  const factory EvolucionEvaPunto({
    required int citaId,
    required String fecha,
    int? evaInicial,
    int? evaFinal,
  }) = _EvolucionEvaPunto;

  factory EvolucionEvaPunto.fromJson(Map<String, dynamic> json) =>
      _$EvolucionEvaPuntoFromJson(json);
}

@freezed
abstract class PlanTratamiento with _$PlanTratamiento {
  const factory PlanTratamiento({
    required int id,
    required int pacienteId,
    required int fisioterapeutaId,
    required String diagnostico,
    String? objetivo,
    required String estado,
    String? fechaInicio,
    String? fechaCierre,
    required int sesionesPrescritas,
    required int sesionesRealizadas,
    required int sesionesRestantes,
    String? ultimaSesion,
    @Default(false) bool alcanzoPrescritas,
    @Default(<EvolucionEvaPunto>[]) List<EvolucionEvaPunto> evolucion,
  }) = _PlanTratamiento;

  factory PlanTratamiento.fromJson(Map<String, dynamic> json) =>
      _$PlanTratamientoFromJson(json);
}
