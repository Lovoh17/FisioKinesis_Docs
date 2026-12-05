// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'orden.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrdenSaldo _$OrdenSaldoFromJson(Map<String, dynamic> json) => _OrdenSaldo(
  id: (json['id'] as num).toInt(),
  numero: json['numero'] as String,
  estado: json['estado'] as String,
  total: (json['total'] as num).toDouble(),
  pagado: (json['pagado'] as num).toDouble(),
  saldo: (json['saldo'] as num).toDouble(),
);

Map<String, dynamic> _$OrdenSaldoToJson(_OrdenSaldo instance) =>
    <String, dynamic>{
      'id': instance.id,
      'numero': instance.numero,
      'estado': instance.estado,
      'total': instance.total,
      'pagado': instance.pagado,
      'saldo': instance.saldo,
    };

_OrdenDetalleItem _$OrdenDetalleItemFromJson(Map<String, dynamic> json) =>
    _OrdenDetalleItem(
      id: (json['id'] as num).toInt(),
      concepto: json['concepto'] as String,
      citaId: (json['citaId'] as num?)?.toInt(),
      descripcion: json['descripcion'] as String,
      cantidad: (json['cantidad'] as num).toInt(),
      precioUnitario: (json['precioUnitario'] as num).toDouble(),
    );

Map<String, dynamic> _$OrdenDetalleItemToJson(_OrdenDetalleItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'concepto': instance.concepto,
      'citaId': instance.citaId,
      'descripcion': instance.descripcion,
      'cantidad': instance.cantidad,
      'precioUnitario': instance.precioUnitario,
    };

_PagoItem _$PagoItemFromJson(Map<String, dynamic> json) => _PagoItem(
  id: (json['id'] as num).toInt(),
  metodo: json['metodo'] as String,
  monto: (json['monto'] as num).toDouble(),
  estado: json['estado'] as String,
  referencia: json['referencia'] as String?,
  pagadoAt: json['pagadoAt'] as String?,
);

Map<String, dynamic> _$PagoItemToJson(_PagoItem instance) => <String, dynamic>{
  'id': instance.id,
  'metodo': instance.metodo,
  'monto': instance.monto,
  'estado': instance.estado,
  'referencia': instance.referencia,
  'pagadoAt': instance.pagadoAt,
};

_Orden _$OrdenFromJson(Map<String, dynamic> json) => _Orden(
  id: (json['id'] as num).toInt(),
  numero: json['numero'] as String,
  estado: json['estado'] as String,
  total: (json['total'] as num).toDouble(),
  pagado: (json['pagado'] as num).toDouble(),
  saldo: (json['saldo'] as num).toDouble(),
  pacienteId: (json['pacienteId'] as num?)?.toInt(),
  pacienteNombre: json['pacienteNombre'] as String?,
  pacienteCodigo: json['pacienteCodigo'] as String?,
  citaInicio: json['citaInicio'] as String?,
  codigoReserva: json['codigoReserva'] as String?,
  creadaAt: json['creadaAt'] as String?,
  detalles:
      (json['detalles'] as List<dynamic>?)
          ?.map((e) => OrdenDetalleItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <OrdenDetalleItem>[],
  pagos:
      (json['pagos'] as List<dynamic>?)
          ?.map((e) => PagoItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PagoItem>[],
);

Map<String, dynamic> _$OrdenToJson(_Orden instance) => <String, dynamic>{
  'id': instance.id,
  'numero': instance.numero,
  'estado': instance.estado,
  'total': instance.total,
  'pagado': instance.pagado,
  'saldo': instance.saldo,
  'pacienteId': instance.pacienteId,
  'pacienteNombre': instance.pacienteNombre,
  'pacienteCodigo': instance.pacienteCodigo,
  'citaInicio': instance.citaInicio,
  'codigoReserva': instance.codigoReserva,
  'creadaAt': instance.creadaAt,
  'detalles': instance.detalles,
  'pagos': instance.pagos,
};
