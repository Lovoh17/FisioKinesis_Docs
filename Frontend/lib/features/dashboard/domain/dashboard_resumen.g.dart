// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_resumen.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DashboardResumen _$DashboardResumenFromJson(
  Map<String, dynamic> json,
) => _DashboardResumen(
  fecha: json['fecha'] as String,
  alcance: json['alcance'] as String,
  citasHoy: CitasHoyResumen.fromJson(json['citasHoy'] as Map<String, dynamic>),
  ocupacion: OcupacionResumen.fromJson(
    json['ocupacion'] as Map<String, dynamic>,
  ),
  noShow30d: NoShowResumen.fromJson(json['noShow30d'] as Map<String, dynamic>),
  proximasCitas:
      (json['proximasCitas'] as List<dynamic>?)
          ?.map((e) => Cita.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <Cita>[],
  porCerrar:
      (json['porCerrar'] as List<dynamic>?)
          ?.map((e) => Cita.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <Cita>[],
  porCerrarTotal: (json['porCerrarTotal'] as num?)?.toInt() ?? 0,
  misCitasHoy: (json['misCitasHoy'] as List<dynamic>?)
      ?.map((e) => Cita.fromJson(e as Map<String, dynamic>))
      .toList(),
  ingresos: json['ingresos'] == null
      ? null
      : IngresosResumen.fromJson(json['ingresos'] as Map<String, dynamic>),
  porCobrar: (json['porCobrar'] as num?)?.toDouble(),
  reservasPorCanal30d: json['reservasPorCanal30d'] == null
      ? null
      : ReservasCanalResumen.fromJson(
          json['reservasPorCanal30d'] as Map<String, dynamic>,
        ),
  alertas: json['alertas'] == null
      ? null
      : AlertasResumen.fromJson(json['alertas'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DashboardResumenToJson(_DashboardResumen instance) =>
    <String, dynamic>{
      'fecha': instance.fecha,
      'alcance': instance.alcance,
      'citasHoy': instance.citasHoy,
      'ocupacion': instance.ocupacion,
      'noShow30d': instance.noShow30d,
      'proximasCitas': instance.proximasCitas,
      'porCerrar': instance.porCerrar,
      'porCerrarTotal': instance.porCerrarTotal,
      'misCitasHoy': instance.misCitasHoy,
      'ingresos': instance.ingresos,
      'porCobrar': instance.porCobrar,
      'reservasPorCanal30d': instance.reservasPorCanal30d,
      'alertas': instance.alertas,
    };

_CitasHoyResumen _$CitasHoyResumenFromJson(Map<String, dynamic> json) =>
    _CitasHoyResumen(
      total: (json['total'] as num).toInt(),
      porEstado:
          (json['porEstado'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const <String, int>{},
    );

Map<String, dynamic> _$CitasHoyResumenToJson(_CitasHoyResumen instance) =>
    <String, dynamic>{'total': instance.total, 'porEstado': instance.porEstado};

_OcupacionResumen _$OcupacionResumenFromJson(Map<String, dynamic> json) =>
    _OcupacionResumen(
      minutosDisponibles: (json['minutosDisponibles'] as num).toInt(),
      minutosReservados: (json['minutosReservados'] as num).toInt(),
      porcentaje: (json['porcentaje'] as num).toDouble(),
    );

Map<String, dynamic> _$OcupacionResumenToJson(_OcupacionResumen instance) =>
    <String, dynamic>{
      'minutosDisponibles': instance.minutosDisponibles,
      'minutosReservados': instance.minutosReservados,
      'porcentaje': instance.porcentaje,
    };

_NoShowResumen _$NoShowResumenFromJson(Map<String, dynamic> json) =>
    _NoShowResumen(
      completadas: (json['completadas'] as num).toInt(),
      noShows: (json['noShows'] as num).toInt(),
      tasa: (json['tasa'] as num).toDouble(),
    );

Map<String, dynamic> _$NoShowResumenToJson(_NoShowResumen instance) =>
    <String, dynamic>{
      'completadas': instance.completadas,
      'noShows': instance.noShows,
      'tasa': instance.tasa,
    };

_IngresosResumen _$IngresosResumenFromJson(Map<String, dynamic> json) =>
    _IngresosResumen(
      hoy: (json['hoy'] as num).toDouble(),
      mes: (json['mes'] as num).toDouble(),
    );

Map<String, dynamic> _$IngresosResumenToJson(_IngresosResumen instance) =>
    <String, dynamic>{'hoy': instance.hoy, 'mes': instance.mes};

_ReservasCanalResumen _$ReservasCanalResumenFromJson(
  Map<String, dynamic> json,
) => _ReservasCanalResumen(
  portal: (json['PORTAL'] as num?)?.toInt() ?? 0,
  recepcion: (json['RECEPCION'] as num?)?.toInt() ?? 0,
  porcentajePortal: (json['porcentajePortal'] as num?)?.toDouble() ?? 0,
);

Map<String, dynamic> _$ReservasCanalResumenToJson(
  _ReservasCanalResumen instance,
) => <String, dynamic>{
  'PORTAL': instance.portal,
  'RECEPCION': instance.recepcion,
  'porcentajePortal': instance.porcentajePortal,
};

_AlertasResumen _$AlertasResumenFromJson(
  Map<String, dynamic> json,
) => _AlertasResumen(
  pacientesConInasistencias:
      (json['pacientesConInasistencias'] as List<dynamic>?)
          ?.map(
            (e) =>
                PacienteInasistenciaAlert.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <PacienteInasistenciaAlert>[],
  ausenciasPorAprobar: (json['ausenciasPorAprobar'] as num?)?.toInt() ?? 0,
  pagosRechazadosHoy: (json['pagosRechazadosHoy'] as num?)?.toInt() ?? 0,
  retencionesPendientes: (json['retencionesPendientes'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$AlertasResumenToJson(_AlertasResumen instance) =>
    <String, dynamic>{
      'pacientesConInasistencias': instance.pacientesConInasistencias,
      'ausenciasPorAprobar': instance.ausenciasPorAprobar,
      'pagosRechazadosHoy': instance.pagosRechazadosHoy,
      'retencionesPendientes': instance.retencionesPendientes,
    };

_PacienteInasistenciaAlert _$PacienteInasistenciaAlertFromJson(
  Map<String, dynamic> json,
) => _PacienteInasistenciaAlert(
  pacienteId: (json['pacienteId'] as num).toInt(),
  noShows: (json['noShows'] as num).toInt(),
);

Map<String, dynamic> _$PacienteInasistenciaAlertToJson(
  _PacienteInasistenciaAlert instance,
) => <String, dynamic>{
  'pacienteId': instance.pacienteId,
  'noShows': instance.noShows,
};
