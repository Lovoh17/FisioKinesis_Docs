import 'package:freezed_annotation/freezed_annotation.dart';

import '../../pagos/domain/orden.dart';

part 'cita.freezed.dart';
part 'cita.g.dart';

@freezed
abstract class Cita with _$Cita {
  const factory Cita({
    required int id,
    required String codigoReserva,
    required String estado,
    String? color,
    required String inicio,
    required String fin,
    String? bloqueoInicio,
    String? bloqueoFin,
    required String modalidad,
    int? consultorioId,
    int? direccionId,
    int? centroHospitalarioId,
    int? servicioId,
    required String servicio,
    required int fisioterapeutaId,
    required String fisioterapeuta,
    @Default(false) bool fisioElegido,
    required int pacienteId,
    required String paciente,
    int? planId,
    String? canalReserva,
    String? reservaExpiraEn,
    int? citaOrigenId,
    String? notas,
    @Default(1) int version,
    OrdenSaldo? orden,
    @Default(<CitaHistorialItem>[]) List<CitaHistorialItem> historial,
  }) = _Cita;

  factory Cita.fromJson(Map<String, dynamic> json) => _$CitaFromJson(json);
}

@freezed
abstract class CitaHistorialItem with _$CitaHistorialItem {
  const factory CitaHistorialItem({
    String? de,
    required String a,
    String? comentario,
    int? usuarioId,
    String? fecha,
  }) = _CitaHistorialItem;

  factory CitaHistorialItem.fromJson(Map<String, dynamic> json) =>
      _$CitaHistorialItemFromJson(json);
}

@freezed
abstract class HorarioLibreSlot with _$HorarioLibreSlot {
  const factory HorarioLibreSlot({
    int? fisioterapeutaId,
    required String inicio,
    required String fin,
    int? consultorioId,
    @Default(<int>[]) List<int> fisioterapeutasIds,
  }) = _HorarioLibreSlot;

  factory HorarioLibreSlot.fromJson(Map<String, dynamic> json) =>
      _$HorarioLibreSlotFromJson(json);
}
