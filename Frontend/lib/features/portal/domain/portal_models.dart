import 'package:freezed_annotation/freezed_annotation.dart';

import '../../citas/domain/cita.dart';
import '../../pagos/domain/orden.dart';

part 'portal_models.freezed.dart';
part 'portal_models.g.dart';

@freezed
abstract class ReservaPortalResult with _$ReservaPortalResult {
  const factory ReservaPortalResult({
    required Cita cita,
    required Orden orden,
    String? expiraEn,
  }) = _ReservaPortalResult;

  factory ReservaPortalResult.fromJson(Map<String, dynamic> json) =>
      _$ReservaPortalResultFromJson(json);
}

@freezed
abstract class MisCitasPortal with _$MisCitasPortal {
  const factory MisCitasPortal({
    @Default(<Cita>[]) List<Cita> proximas,
    @Default(<Cita>[]) List<Cita> historial,
  }) = _MisCitasPortal;

  factory MisCitasPortal.fromJson(Map<String, dynamic> json) =>
      _$MisCitasPortalFromJson(json);
}
