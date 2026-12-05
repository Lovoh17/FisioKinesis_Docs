import 'package:freezed_annotation/freezed_annotation.dart';

part 'orden.freezed.dart';
part 'orden.g.dart';

@freezed
abstract class OrdenSaldo with _$OrdenSaldo {
  const factory OrdenSaldo({
    required int id,
    required String numero,
    required String estado,
    required double total,
    required double pagado,
    required double saldo,
  }) = _OrdenSaldo;

  factory OrdenSaldo.fromJson(Map<String, dynamic> json) =>
      _$OrdenSaldoFromJson(json);
}

@freezed
abstract class OrdenDetalleItem with _$OrdenDetalleItem {
  const factory OrdenDetalleItem({
    required int id,
    required String concepto,
    int? citaId,
    required String descripcion,
    required int cantidad,
    required double precioUnitario,
  }) = _OrdenDetalleItem;

  factory OrdenDetalleItem.fromJson(Map<String, dynamic> json) =>
      _$OrdenDetalleItemFromJson(json);
}

@freezed
abstract class PagoItem with _$PagoItem {
  const factory PagoItem({
    required int id,
    required String metodo,
    required double monto,
    required String estado,
    String? referencia,
    String? pagadoAt,
  }) = _PagoItem;

  factory PagoItem.fromJson(Map<String, dynamic> json) =>
      _$PagoItemFromJson(json);
}

@freezed
abstract class Orden with _$Orden {
  const factory Orden({
    required int id,
    required String numero,
    required String estado,
    required double total,
    required double pagado,
    required double saldo,
    int? pacienteId,
    String? pacienteNombre,
    String? pacienteCodigo,
    String? citaInicio,
    String? codigoReserva,
    String? creadaAt,
    @Default(<OrdenDetalleItem>[]) List<OrdenDetalleItem> detalles,
    @Default(<PagoItem>[]) List<PagoItem> pagos,
  }) = _Orden;

  factory Orden.fromJson(Map<String, dynamic> json) => _$OrdenFromJson(json);
}
