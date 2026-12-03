// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cita.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Cita _$CitaFromJson(Map<String, dynamic> json) => _Cita(
  id: (json['id'] as num).toInt(),
  codigoReserva: json['codigoReserva'] as String,
  estado: json['estado'] as String,
  color: json['color'] as String?,
  inicio: json['inicio'] as String,
  fin: json['fin'] as String,
  bloqueoInicio: json['bloqueoInicio'] as String?,
  bloqueoFin: json['bloqueoFin'] as String?,
  modalidad: json['modalidad'] as String,
  consultorioId: (json['consultorioId'] as num?)?.toInt(),
  direccionId: (json['direccionId'] as num?)?.toInt(),
  centroHospitalarioId: (json['centroHospitalarioId'] as num?)?.toInt(),
  servicioId: (json['servicioId'] as num?)?.toInt(),
  servicio: json['servicio'] as String,
  fisioterapeutaId: (json['fisioterapeutaId'] as num).toInt(),
  fisioterapeuta: json['fisioterapeuta'] as String,
  fisioElegido: json['fisioElegido'] as bool? ?? false,
  pacienteId: (json['pacienteId'] as num).toInt(),
  paciente: json['paciente'] as String,
  planId: (json['planId'] as num?)?.toInt(),
  canalReserva: json['canalReserva'] as String?,
  reservaExpiraEn: json['reservaExpiraEn'] as String?,
  citaOrigenId: (json['citaOrigenId'] as num?)?.toInt(),
  notas: json['notas'] as String?,
  version: (json['version'] as num?)?.toInt() ?? 1,
  orden: json['orden'] == null
      ? null
      : OrdenSaldo.fromJson(json['orden'] as Map<String, dynamic>),
  historial:
      (json['historial'] as List<dynamic>?)
          ?.map((e) => CitaHistorialItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CitaHistorialItem>[],
);

Map<String, dynamic> _$CitaToJson(_Cita instance) => <String, dynamic>{
  'id': instance.id,
  'codigoReserva': instance.codigoReserva,
  'estado': instance.estado,
  'color': instance.color,
  'inicio': instance.inicio,
  'fin': instance.fin,
  'bloqueoInicio': instance.bloqueoInicio,
  'bloqueoFin': instance.bloqueoFin,
  'modalidad': instance.modalidad,
  'consultorioId': instance.consultorioId,
  'direccionId': instance.direccionId,
  'centroHospitalarioId': instance.centroHospitalarioId,
  'servicioId': instance.servicioId,
  'servicio': instance.servicio,
  'fisioterapeutaId': instance.fisioterapeutaId,
  'fisioterapeuta': instance.fisioterapeuta,
  'fisioElegido': instance.fisioElegido,
  'pacienteId': instance.pacienteId,
  'paciente': instance.paciente,
  'planId': instance.planId,
  'canalReserva': instance.canalReserva,
  'reservaExpiraEn': instance.reservaExpiraEn,
  'citaOrigenId': instance.citaOrigenId,
  'notas': instance.notas,
  'version': instance.version,
  'orden': instance.orden,
  'historial': instance.historial,
};

_CitaHistorialItem _$CitaHistorialItemFromJson(Map<String, dynamic> json) =>
    _CitaHistorialItem(
      de: json['de'] as String?,
      a: json['a'] as String,
      comentario: json['comentario'] as String?,
      usuarioId: (json['usuarioId'] as num?)?.toInt(),
      fecha: json['fecha'] as String?,
    );

Map<String, dynamic> _$CitaHistorialItemToJson(_CitaHistorialItem instance) =>
    <String, dynamic>{
      'de': instance.de,
      'a': instance.a,
      'comentario': instance.comentario,
      'usuarioId': instance.usuarioId,
      'fecha': instance.fecha,
    };

_HorarioLibreSlot _$HorarioLibreSlotFromJson(Map<String, dynamic> json) =>
    _HorarioLibreSlot(
      fisioterapeutaId: (json['fisioterapeutaId'] as num?)?.toInt(),
      inicio: json['inicio'] as String,
      fin: json['fin'] as String,
      consultorioId: (json['consultorioId'] as num?)?.toInt(),
      fisioterapeutasIds:
          (json['fisioterapeutasIds'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const <int>[],
    );

Map<String, dynamic> _$HorarioLibreSlotToJson(_HorarioLibreSlot instance) =>
    <String, dynamic>{
      'fisioterapeutaId': instance.fisioterapeutaId,
      'inicio': instance.inicio,
      'fin': instance.fin,
      'consultorioId': instance.consultorioId,
      'fisioterapeutasIds': instance.fisioterapeutasIds,
    };
