import 'package:freezed_annotation/freezed_annotation.dart';

import '../../citas/domain/cita.dart';

part 'dashboard_resumen.freezed.dart';
part 'dashboard_resumen.g.dart';

@freezed
abstract class DashboardResumen with _$DashboardResumen {
  const factory DashboardResumen({
    required String fecha,
    required String alcance,
    required CitasHoyResumen citasHoy,
    required OcupacionResumen ocupacion,
    required NoShowResumen noShow30d,
    @Default(<Cita>[]) List<Cita> proximasCitas,
    @Default(<Cita>[]) List<Cita> porCerrar,
    @Default(0) int porCerrarTotal,
    List<Cita>? misCitasHoy,
    IngresosResumen? ingresos,
    double? porCobrar,
    ReservasCanalResumen? reservasPorCanal30d,
    AlertasResumen? alertas,
  }) = _DashboardResumen;

  factory DashboardResumen.fromJson(Map<String, dynamic> json) =>
      _$DashboardResumenFromJson(json);
}

@freezed
abstract class CitasHoyResumen with _$CitasHoyResumen {
  const factory CitasHoyResumen({
    required int total,
    @Default(<String, int>{}) Map<String, int> porEstado,
  }) = _CitasHoyResumen;

  factory CitasHoyResumen.fromJson(Map<String, dynamic> json) =>
      _$CitasHoyResumenFromJson(json);
}

@freezed
abstract class OcupacionResumen with _$OcupacionResumen {
  const factory OcupacionResumen({
    required int minutosDisponibles,
    required int minutosReservados,
    required double porcentaje,
  }) = _OcupacionResumen;

  factory OcupacionResumen.fromJson(Map<String, dynamic> json) =>
      _$OcupacionResumenFromJson(json);
}

@freezed
abstract class NoShowResumen with _$NoShowResumen {
  const factory NoShowResumen({
    required int completadas,
    required int noShows,
    required double tasa,
  }) = _NoShowResumen;

  factory NoShowResumen.fromJson(Map<String, dynamic> json) =>
      _$NoShowResumenFromJson(json);
}

@freezed
abstract class IngresosResumen with _$IngresosResumen {
  const factory IngresosResumen({
    required double hoy,
    required double mes,
  }) = _IngresosResumen;

  factory IngresosResumen.fromJson(Map<String, dynamic> json) =>
      _$IngresosResumenFromJson(json);
}

@freezed
abstract class ReservasCanalResumen with _$ReservasCanalResumen {
  const factory ReservasCanalResumen({
    @JsonKey(name: 'PORTAL') @Default(0) int portal,
    @JsonKey(name: 'RECEPCION') @Default(0) int recepcion,
    @Default(0) double porcentajePortal,
  }) = _ReservasCanalResumen;

  factory ReservasCanalResumen.fromJson(Map<String, dynamic> json) =>
      _$ReservasCanalResumenFromJson(json);
}

@freezed
abstract class AlertasResumen with _$AlertasResumen {
  const factory AlertasResumen({
    @Default(<PacienteInasistenciaAlert>[])
    List<PacienteInasistenciaAlert> pacientesConInasistencias,
    @Default(0) int ausenciasPorAprobar,
    @Default(0) int pagosRechazadosHoy,
    @Default(0) int retencionesPendientes,
  }) = _AlertasResumen;

  factory AlertasResumen.fromJson(Map<String, dynamic> json) =>
      _$AlertasResumenFromJson(json);
}

@freezed
abstract class PacienteInasistenciaAlert with _$PacienteInasistenciaAlert {
  const factory PacienteInasistenciaAlert({
    required int pacienteId,
    required int noShows,
  }) = _PacienteInasistenciaAlert;

  factory PacienteInasistenciaAlert.fromJson(Map<String, dynamic> json) =>
      _$PacienteInasistenciaAlertFromJson(json);
}
