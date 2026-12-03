import 'package:freezed_annotation/freezed_annotation.dart';

import '../../citas/domain/cita.dart';
import '../../personal/domain/fisioterapeuta.dart';

part 'calendario_data.freezed.dart';
part 'calendario_data.g.dart';

@freezed
abstract class CalendarioData with _$CalendarioData {
  const factory CalendarioData({
    required String zonaHoraria,
    @Default(<FisioterapeutaItem>[]) List<FisioterapeutaItem> fisioterapeutas,
    @Default(<CalendarioDia>[]) List<CalendarioDia> dias,
    @Default(<Cita>[]) List<Cita> citas,
  }) = _CalendarioData;

  factory CalendarioData.fromJson(Map<String, dynamic> json) =>
      _$CalendarioDataFromJson(json);
}

@freezed
abstract class CalendarioDia with _$CalendarioDia {
  const factory CalendarioDia({
    required String fecha,
    CalendarioFeriado? feriado,
    @Default(<CalendarioDiaFisio>[]) List<CalendarioDiaFisio> fisioterapeutas,
  }) = _CalendarioDia;

  factory CalendarioDia.fromJson(Map<String, dynamic> json) =>
      _$CalendarioDiaFromJson(json);
}

@freezed
abstract class CalendarioFeriado with _$CalendarioFeriado {
  const factory CalendarioFeriado({
    required String nombre,
    @Default(true) bool cierraClinica,
  }) = _CalendarioFeriado;

  factory CalendarioFeriado.fromJson(Map<String, dynamic> json) =>
      _$CalendarioFeriadoFromJson(json);
}

@freezed
abstract class CalendarioDiaFisio with _$CalendarioDiaFisio {
  const factory CalendarioDiaFisio({
    required int id,
    @Default(<CalendarioBloque>[]) List<CalendarioBloque> bloques,
    @Default(<CalendarioAusencia>[]) List<CalendarioAusencia> ausencias,
  }) = _CalendarioDiaFisio;

  factory CalendarioDiaFisio.fromJson(Map<String, dynamic> json) =>
      _$CalendarioDiaFisioFromJson(json);
}

@freezed
abstract class CalendarioBloque with _$CalendarioBloque {
  const factory CalendarioBloque({
    required String inicio,
    required String fin,
    @Default(<CalendarioDescanso>[]) List<CalendarioDescanso> descansos,
  }) = _CalendarioBloque;

  factory CalendarioBloque.fromJson(Map<String, dynamic> json) =>
      _$CalendarioBloqueFromJson(json);
}

@freezed
abstract class CalendarioDescanso with _$CalendarioDescanso {
  const factory CalendarioDescanso({
    required String inicio,
    required String fin,
    String? descripcion,
  }) = _CalendarioDescanso;

  factory CalendarioDescanso.fromJson(Map<String, dynamic> json) =>
      _$CalendarioDescansoFromJson(json);
}

@freezed
abstract class CalendarioAusencia with _$CalendarioAusencia {
  const factory CalendarioAusencia({
    required String inicio,
    required String fin,
    String? motivo,
  }) = _CalendarioAusencia;

  factory CalendarioAusencia.fromJson(Map<String, dynamic> json) =>
      _$CalendarioAusenciaFromJson(json);
}
