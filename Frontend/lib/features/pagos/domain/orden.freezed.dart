// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'orden.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrdenSaldo {

 int get id; String get numero; String get estado; double get total; double get pagado; double get saldo;
/// Create a copy of OrdenSaldo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrdenSaldoCopyWith<OrdenSaldo> get copyWith => _$OrdenSaldoCopyWithImpl<OrdenSaldo>(this as OrdenSaldo, _$identity);

  /// Serializes this OrdenSaldo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrdenSaldo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrdenSaldo&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.numero, _this.numero) || other.numero == _this.numero)&&(identical(other.estado, _this.estado) || other.estado == _this.estado)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.pagado, _this.pagado) || other.pagado == _this.pagado)&&(identical(other.saldo, _this.saldo) || other.saldo == _this.saldo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrdenSaldo;
  return Object.hash(runtimeType,_this.id,_this.numero,_this.estado,_this.total,_this.pagado,_this.saldo);
}

@override
String toString() {
  final _this = this as OrdenSaldo;
  return 'OrdenSaldo(id: ${_this.id}, numero: ${_this.numero}, estado: ${_this.estado}, total: ${_this.total}, pagado: ${_this.pagado}, saldo: ${_this.saldo})';
}


}

/// @nodoc
abstract mixin class $OrdenSaldoCopyWith<$Res>  {
  factory $OrdenSaldoCopyWith(OrdenSaldo value, $Res Function(OrdenSaldo) _then) = _$OrdenSaldoCopyWithImpl;
@useResult
$Res call({
 int id, String numero, String estado, double total, double pagado, double saldo
});




}
/// @nodoc
class _$OrdenSaldoCopyWithImpl<$Res>
    implements $OrdenSaldoCopyWith<$Res> {
  _$OrdenSaldoCopyWithImpl(this._self, this._then);

  final OrdenSaldo _self;
  final $Res Function(OrdenSaldo) _then;

/// Create a copy of OrdenSaldo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? numero = null,Object? estado = null,Object? total = null,Object? pagado = null,Object? saldo = null,}) {
  return _then(OrdenSaldo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,numero: null == numero ? _self.numero : numero // ignore: cast_nullable_to_non_nullable
as String,estado: null == estado ? _self.estado : estado // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,pagado: null == pagado ? _self.pagado : pagado // ignore: cast_nullable_to_non_nullable
as double,saldo: null == saldo ? _self.saldo : saldo // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [OrdenSaldo].
extension OrdenSaldoPatterns on OrdenSaldo {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrdenSaldo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrdenSaldo() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrdenSaldo value)  $default,){
final _that = this;
switch (_that) {
case _OrdenSaldo():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrdenSaldo value)?  $default,){
final _that = this;
switch (_that) {
case _OrdenSaldo() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String numero,  String estado,  double total,  double pagado,  double saldo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrdenSaldo() when $default != null:
return $default(_that.id,_that.numero,_that.estado,_that.total,_that.pagado,_that.saldo);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String numero,  String estado,  double total,  double pagado,  double saldo)  $default,) {final _that = this;
switch (_that) {
case _OrdenSaldo():
return $default(_that.id,_that.numero,_that.estado,_that.total,_that.pagado,_that.saldo);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String numero,  String estado,  double total,  double pagado,  double saldo)?  $default,) {final _that = this;
switch (_that) {
case _OrdenSaldo() when $default != null:
return $default(_that.id,_that.numero,_that.estado,_that.total,_that.pagado,_that.saldo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrdenSaldo implements OrdenSaldo {
  const _OrdenSaldo({required this.id, required this.numero, required this.estado, required this.total, required this.pagado, required this.saldo});
  factory _OrdenSaldo.fromJson(Map<String, dynamic> json) => _$OrdenSaldoFromJson(json);

@override final  int id;
@override final  String numero;
@override final  String estado;
@override final  double total;
@override final  double pagado;
@override final  double saldo;

/// Create a copy of OrdenSaldo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrdenSaldoCopyWith<_OrdenSaldo> get copyWith => __$OrdenSaldoCopyWithImpl<_OrdenSaldo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrdenSaldoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrdenSaldo&&(identical(other.id, id) || other.id == id)&&(identical(other.numero, numero) || other.numero == numero)&&(identical(other.estado, estado) || other.estado == estado)&&(identical(other.total, total) || other.total == total)&&(identical(other.pagado, pagado) || other.pagado == pagado)&&(identical(other.saldo, saldo) || other.saldo == saldo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,numero,estado,total,pagado,saldo);
}

@override
String toString() {
    return 'OrdenSaldo(id: $id, numero: $numero, estado: $estado, total: $total, pagado: $pagado, saldo: $saldo)';
}


}

/// @nodoc
abstract mixin class _$OrdenSaldoCopyWith<$Res> implements $OrdenSaldoCopyWith<$Res> {
  factory _$OrdenSaldoCopyWith(_OrdenSaldo value, $Res Function(_OrdenSaldo) _then) = __$OrdenSaldoCopyWithImpl;
@override @useResult
$Res call({
 int id, String numero, String estado, double total, double pagado, double saldo
});




}
/// @nodoc
class __$OrdenSaldoCopyWithImpl<$Res>
    implements _$OrdenSaldoCopyWith<$Res> {
  __$OrdenSaldoCopyWithImpl(this._self, this._then);

  final _OrdenSaldo _self;
  final $Res Function(_OrdenSaldo) _then;

/// Create a copy of OrdenSaldo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? numero = null,Object? estado = null,Object? total = null,Object? pagado = null,Object? saldo = null,}) {
  return _then(_OrdenSaldo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,numero: null == numero ? _self.numero : numero // ignore: cast_nullable_to_non_nullable
as String,estado: null == estado ? _self.estado : estado // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,pagado: null == pagado ? _self.pagado : pagado // ignore: cast_nullable_to_non_nullable
as double,saldo: null == saldo ? _self.saldo : saldo // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$OrdenDetalleItem {

 int get id; String get concepto; int? get citaId; String get descripcion; int get cantidad; double get precioUnitario;
/// Create a copy of OrdenDetalleItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrdenDetalleItemCopyWith<OrdenDetalleItem> get copyWith => _$OrdenDetalleItemCopyWithImpl<OrdenDetalleItem>(this as OrdenDetalleItem, _$identity);

  /// Serializes this OrdenDetalleItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrdenDetalleItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrdenDetalleItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.concepto, _this.concepto) || other.concepto == _this.concepto)&&(identical(other.citaId, _this.citaId) || other.citaId == _this.citaId)&&(identical(other.descripcion, _this.descripcion) || other.descripcion == _this.descripcion)&&(identical(other.cantidad, _this.cantidad) || other.cantidad == _this.cantidad)&&(identical(other.precioUnitario, _this.precioUnitario) || other.precioUnitario == _this.precioUnitario));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrdenDetalleItem;
  return Object.hash(runtimeType,_this.id,_this.concepto,_this.citaId,_this.descripcion,_this.cantidad,_this.precioUnitario);
}

@override
String toString() {
  final _this = this as OrdenDetalleItem;
  return 'OrdenDetalleItem(id: ${_this.id}, concepto: ${_this.concepto}, citaId: ${_this.citaId}, descripcion: ${_this.descripcion}, cantidad: ${_this.cantidad}, precioUnitario: ${_this.precioUnitario})';
}


}

/// @nodoc
abstract mixin class $OrdenDetalleItemCopyWith<$Res>  {
  factory $OrdenDetalleItemCopyWith(OrdenDetalleItem value, $Res Function(OrdenDetalleItem) _then) = _$OrdenDetalleItemCopyWithImpl;
@useResult
$Res call({
 int id, String concepto, int? citaId, String descripcion, int cantidad, double precioUnitario
});




}
/// @nodoc
class _$OrdenDetalleItemCopyWithImpl<$Res>
    implements $OrdenDetalleItemCopyWith<$Res> {
  _$OrdenDetalleItemCopyWithImpl(this._self, this._then);

  final OrdenDetalleItem _self;
  final $Res Function(OrdenDetalleItem) _then;

/// Create a copy of OrdenDetalleItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? concepto = null,Object? citaId = freezed,Object? descripcion = null,Object? cantidad = null,Object? precioUnitario = null,}) {
  return _then(OrdenDetalleItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,concepto: null == concepto ? _self.concepto : concepto // ignore: cast_nullable_to_non_nullable
as String,citaId: freezed == citaId ? _self.citaId : citaId // ignore: cast_nullable_to_non_nullable
as int?,descripcion: null == descripcion ? _self.descripcion : descripcion // ignore: cast_nullable_to_non_nullable
as String,cantidad: null == cantidad ? _self.cantidad : cantidad // ignore: cast_nullable_to_non_nullable
as int,precioUnitario: null == precioUnitario ? _self.precioUnitario : precioUnitario // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [OrdenDetalleItem].
extension OrdenDetalleItemPatterns on OrdenDetalleItem {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrdenDetalleItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrdenDetalleItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrdenDetalleItem value)  $default,){
final _that = this;
switch (_that) {
case _OrdenDetalleItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrdenDetalleItem value)?  $default,){
final _that = this;
switch (_that) {
case _OrdenDetalleItem() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String concepto,  int? citaId,  String descripcion,  int cantidad,  double precioUnitario)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrdenDetalleItem() when $default != null:
return $default(_that.id,_that.concepto,_that.citaId,_that.descripcion,_that.cantidad,_that.precioUnitario);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String concepto,  int? citaId,  String descripcion,  int cantidad,  double precioUnitario)  $default,) {final _that = this;
switch (_that) {
case _OrdenDetalleItem():
return $default(_that.id,_that.concepto,_that.citaId,_that.descripcion,_that.cantidad,_that.precioUnitario);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String concepto,  int? citaId,  String descripcion,  int cantidad,  double precioUnitario)?  $default,) {final _that = this;
switch (_that) {
case _OrdenDetalleItem() when $default != null:
return $default(_that.id,_that.concepto,_that.citaId,_that.descripcion,_that.cantidad,_that.precioUnitario);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrdenDetalleItem implements OrdenDetalleItem {
  const _OrdenDetalleItem({required this.id, required this.concepto, this.citaId, required this.descripcion, required this.cantidad, required this.precioUnitario});
  factory _OrdenDetalleItem.fromJson(Map<String, dynamic> json) => _$OrdenDetalleItemFromJson(json);

@override final  int id;
@override final  String concepto;
@override final  int? citaId;
@override final  String descripcion;
@override final  int cantidad;
@override final  double precioUnitario;

/// Create a copy of OrdenDetalleItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrdenDetalleItemCopyWith<_OrdenDetalleItem> get copyWith => __$OrdenDetalleItemCopyWithImpl<_OrdenDetalleItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrdenDetalleItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrdenDetalleItem&&(identical(other.id, id) || other.id == id)&&(identical(other.concepto, concepto) || other.concepto == concepto)&&(identical(other.citaId, citaId) || other.citaId == citaId)&&(identical(other.descripcion, descripcion) || other.descripcion == descripcion)&&(identical(other.cantidad, cantidad) || other.cantidad == cantidad)&&(identical(other.precioUnitario, precioUnitario) || other.precioUnitario == precioUnitario));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,concepto,citaId,descripcion,cantidad,precioUnitario);
}

@override
String toString() {
    return 'OrdenDetalleItem(id: $id, concepto: $concepto, citaId: $citaId, descripcion: $descripcion, cantidad: $cantidad, precioUnitario: $precioUnitario)';
}


}

/// @nodoc
abstract mixin class _$OrdenDetalleItemCopyWith<$Res> implements $OrdenDetalleItemCopyWith<$Res> {
  factory _$OrdenDetalleItemCopyWith(_OrdenDetalleItem value, $Res Function(_OrdenDetalleItem) _then) = __$OrdenDetalleItemCopyWithImpl;
@override @useResult
$Res call({
 int id, String concepto, int? citaId, String descripcion, int cantidad, double precioUnitario
});




}
/// @nodoc
class __$OrdenDetalleItemCopyWithImpl<$Res>
    implements _$OrdenDetalleItemCopyWith<$Res> {
  __$OrdenDetalleItemCopyWithImpl(this._self, this._then);

  final _OrdenDetalleItem _self;
  final $Res Function(_OrdenDetalleItem) _then;

/// Create a copy of OrdenDetalleItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? concepto = null,Object? citaId = freezed,Object? descripcion = null,Object? cantidad = null,Object? precioUnitario = null,}) {
  return _then(_OrdenDetalleItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,concepto: null == concepto ? _self.concepto : concepto // ignore: cast_nullable_to_non_nullable
as String,citaId: freezed == citaId ? _self.citaId : citaId // ignore: cast_nullable_to_non_nullable
as int?,descripcion: null == descripcion ? _self.descripcion : descripcion // ignore: cast_nullable_to_non_nullable
as String,cantidad: null == cantidad ? _self.cantidad : cantidad // ignore: cast_nullable_to_non_nullable
as int,precioUnitario: null == precioUnitario ? _self.precioUnitario : precioUnitario // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$PagoItem {

 int get id; String get metodo; double get monto; String get estado; String? get referencia; String? get pagadoAt;
/// Create a copy of PagoItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PagoItemCopyWith<PagoItem> get copyWith => _$PagoItemCopyWithImpl<PagoItem>(this as PagoItem, _$identity);

  /// Serializes this PagoItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PagoItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PagoItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.metodo, _this.metodo) || other.metodo == _this.metodo)&&(identical(other.monto, _this.monto) || other.monto == _this.monto)&&(identical(other.estado, _this.estado) || other.estado == _this.estado)&&(identical(other.referencia, _this.referencia) || other.referencia == _this.referencia)&&(identical(other.pagadoAt, _this.pagadoAt) || other.pagadoAt == _this.pagadoAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PagoItem;
  return Object.hash(runtimeType,_this.id,_this.metodo,_this.monto,_this.estado,_this.referencia,_this.pagadoAt);
}

@override
String toString() {
  final _this = this as PagoItem;
  return 'PagoItem(id: ${_this.id}, metodo: ${_this.metodo}, monto: ${_this.monto}, estado: ${_this.estado}, referencia: ${_this.referencia}, pagadoAt: ${_this.pagadoAt})';
}


}

/// @nodoc
abstract mixin class $PagoItemCopyWith<$Res>  {
  factory $PagoItemCopyWith(PagoItem value, $Res Function(PagoItem) _then) = _$PagoItemCopyWithImpl;
@useResult
$Res call({
 int id, String metodo, double monto, String estado, String? referencia, String? pagadoAt
});




}
/// @nodoc
class _$PagoItemCopyWithImpl<$Res>
    implements $PagoItemCopyWith<$Res> {
  _$PagoItemCopyWithImpl(this._self, this._then);

  final PagoItem _self;
  final $Res Function(PagoItem) _then;

/// Create a copy of PagoItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? metodo = null,Object? monto = null,Object? estado = null,Object? referencia = freezed,Object? pagadoAt = freezed,}) {
  return _then(PagoItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,metodo: null == metodo ? _self.metodo : metodo // ignore: cast_nullable_to_non_nullable
as String,monto: null == monto ? _self.monto : monto // ignore: cast_nullable_to_non_nullable
as double,estado: null == estado ? _self.estado : estado // ignore: cast_nullable_to_non_nullable
as String,referencia: freezed == referencia ? _self.referencia : referencia // ignore: cast_nullable_to_non_nullable
as String?,pagadoAt: freezed == pagadoAt ? _self.pagadoAt : pagadoAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PagoItem].
extension PagoItemPatterns on PagoItem {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PagoItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PagoItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PagoItem value)  $default,){
final _that = this;
switch (_that) {
case _PagoItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PagoItem value)?  $default,){
final _that = this;
switch (_that) {
case _PagoItem() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String metodo,  double monto,  String estado,  String? referencia,  String? pagadoAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PagoItem() when $default != null:
return $default(_that.id,_that.metodo,_that.monto,_that.estado,_that.referencia,_that.pagadoAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String metodo,  double monto,  String estado,  String? referencia,  String? pagadoAt)  $default,) {final _that = this;
switch (_that) {
case _PagoItem():
return $default(_that.id,_that.metodo,_that.monto,_that.estado,_that.referencia,_that.pagadoAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String metodo,  double monto,  String estado,  String? referencia,  String? pagadoAt)?  $default,) {final _that = this;
switch (_that) {
case _PagoItem() when $default != null:
return $default(_that.id,_that.metodo,_that.monto,_that.estado,_that.referencia,_that.pagadoAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PagoItem implements PagoItem {
  const _PagoItem({required this.id, required this.metodo, required this.monto, required this.estado, this.referencia, this.pagadoAt});
  factory _PagoItem.fromJson(Map<String, dynamic> json) => _$PagoItemFromJson(json);

@override final  int id;
@override final  String metodo;
@override final  double monto;
@override final  String estado;
@override final  String? referencia;
@override final  String? pagadoAt;

/// Create a copy of PagoItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PagoItemCopyWith<_PagoItem> get copyWith => __$PagoItemCopyWithImpl<_PagoItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PagoItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PagoItem&&(identical(other.id, id) || other.id == id)&&(identical(other.metodo, metodo) || other.metodo == metodo)&&(identical(other.monto, monto) || other.monto == monto)&&(identical(other.estado, estado) || other.estado == estado)&&(identical(other.referencia, referencia) || other.referencia == referencia)&&(identical(other.pagadoAt, pagadoAt) || other.pagadoAt == pagadoAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,metodo,monto,estado,referencia,pagadoAt);
}

@override
String toString() {
    return 'PagoItem(id: $id, metodo: $metodo, monto: $monto, estado: $estado, referencia: $referencia, pagadoAt: $pagadoAt)';
}


}

/// @nodoc
abstract mixin class _$PagoItemCopyWith<$Res> implements $PagoItemCopyWith<$Res> {
  factory _$PagoItemCopyWith(_PagoItem value, $Res Function(_PagoItem) _then) = __$PagoItemCopyWithImpl;
@override @useResult
$Res call({
 int id, String metodo, double monto, String estado, String? referencia, String? pagadoAt
});




}
/// @nodoc
class __$PagoItemCopyWithImpl<$Res>
    implements _$PagoItemCopyWith<$Res> {
  __$PagoItemCopyWithImpl(this._self, this._then);

  final _PagoItem _self;
  final $Res Function(_PagoItem) _then;

/// Create a copy of PagoItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? metodo = null,Object? monto = null,Object? estado = null,Object? referencia = freezed,Object? pagadoAt = freezed,}) {
  return _then(_PagoItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,metodo: null == metodo ? _self.metodo : metodo // ignore: cast_nullable_to_non_nullable
as String,monto: null == monto ? _self.monto : monto // ignore: cast_nullable_to_non_nullable
as double,estado: null == estado ? _self.estado : estado // ignore: cast_nullable_to_non_nullable
as String,referencia: freezed == referencia ? _self.referencia : referencia // ignore: cast_nullable_to_non_nullable
as String?,pagadoAt: freezed == pagadoAt ? _self.pagadoAt : pagadoAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Orden {

 int get id; String get numero; String get estado; double get total; double get pagado; double get saldo; int? get pacienteId; String? get pacienteNombre; String? get pacienteCodigo; String? get citaInicio; String? get codigoReserva; String? get creadaAt; List<OrdenDetalleItem> get detalles; List<PagoItem> get pagos;
/// Create a copy of Orden
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrdenCopyWith<Orden> get copyWith => _$OrdenCopyWithImpl<Orden>(this as Orden, _$identity);

  /// Serializes this Orden to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Orden;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Orden&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.numero, _this.numero) || other.numero == _this.numero)&&(identical(other.estado, _this.estado) || other.estado == _this.estado)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.pagado, _this.pagado) || other.pagado == _this.pagado)&&(identical(other.saldo, _this.saldo) || other.saldo == _this.saldo)&&(identical(other.pacienteId, _this.pacienteId) || other.pacienteId == _this.pacienteId)&&(identical(other.pacienteNombre, _this.pacienteNombre) || other.pacienteNombre == _this.pacienteNombre)&&(identical(other.pacienteCodigo, _this.pacienteCodigo) || other.pacienteCodigo == _this.pacienteCodigo)&&(identical(other.citaInicio, _this.citaInicio) || other.citaInicio == _this.citaInicio)&&(identical(other.codigoReserva, _this.codigoReserva) || other.codigoReserva == _this.codigoReserva)&&(identical(other.creadaAt, _this.creadaAt) || other.creadaAt == _this.creadaAt)&&const DeepCollectionEquality().equals(other.detalles, _this.detalles)&&const DeepCollectionEquality().equals(other.pagos, _this.pagos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Orden;
  return Object.hash(runtimeType,_this.id,_this.numero,_this.estado,_this.total,_this.pagado,_this.saldo,_this.pacienteId,_this.pacienteNombre,_this.pacienteCodigo,_this.citaInicio,_this.codigoReserva,_this.creadaAt,const DeepCollectionEquality().hash(_this.detalles),const DeepCollectionEquality().hash(_this.pagos));
}

@override
String toString() {
  final _this = this as Orden;
  return 'Orden(id: ${_this.id}, numero: ${_this.numero}, estado: ${_this.estado}, total: ${_this.total}, pagado: ${_this.pagado}, saldo: ${_this.saldo}, pacienteId: ${_this.pacienteId}, pacienteNombre: ${_this.pacienteNombre}, pacienteCodigo: ${_this.pacienteCodigo}, citaInicio: ${_this.citaInicio}, codigoReserva: ${_this.codigoReserva}, creadaAt: ${_this.creadaAt}, detalles: ${_this.detalles}, pagos: ${_this.pagos})';
}


}

/// @nodoc
abstract mixin class $OrdenCopyWith<$Res>  {
  factory $OrdenCopyWith(Orden value, $Res Function(Orden) _then) = _$OrdenCopyWithImpl;
@useResult
$Res call({
 int id, String numero, String estado, double total, double pagado, double saldo, int? pacienteId, String? pacienteNombre, String? pacienteCodigo, String? citaInicio, String? codigoReserva, String? creadaAt, List<OrdenDetalleItem> detalles, List<PagoItem> pagos
});




}
/// @nodoc
class _$OrdenCopyWithImpl<$Res>
    implements $OrdenCopyWith<$Res> {
  _$OrdenCopyWithImpl(this._self, this._then);

  final Orden _self;
  final $Res Function(Orden) _then;

/// Create a copy of Orden
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? numero = null,Object? estado = null,Object? total = null,Object? pagado = null,Object? saldo = null,Object? pacienteId = freezed,Object? pacienteNombre = freezed,Object? pacienteCodigo = freezed,Object? citaInicio = freezed,Object? codigoReserva = freezed,Object? creadaAt = freezed,Object? detalles = null,Object? pagos = null,}) {
  return _then(Orden(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,numero: null == numero ? _self.numero : numero // ignore: cast_nullable_to_non_nullable
as String,estado: null == estado ? _self.estado : estado // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,pagado: null == pagado ? _self.pagado : pagado // ignore: cast_nullable_to_non_nullable
as double,saldo: null == saldo ? _self.saldo : saldo // ignore: cast_nullable_to_non_nullable
as double,pacienteId: freezed == pacienteId ? _self.pacienteId : pacienteId // ignore: cast_nullable_to_non_nullable
as int?,pacienteNombre: freezed == pacienteNombre ? _self.pacienteNombre : pacienteNombre // ignore: cast_nullable_to_non_nullable
as String?,pacienteCodigo: freezed == pacienteCodigo ? _self.pacienteCodigo : pacienteCodigo // ignore: cast_nullable_to_non_nullable
as String?,citaInicio: freezed == citaInicio ? _self.citaInicio : citaInicio // ignore: cast_nullable_to_non_nullable
as String?,codigoReserva: freezed == codigoReserva ? _self.codigoReserva : codigoReserva // ignore: cast_nullable_to_non_nullable
as String?,creadaAt: freezed == creadaAt ? _self.creadaAt : creadaAt // ignore: cast_nullable_to_non_nullable
as String?,detalles: null == detalles ? _self.detalles : detalles // ignore: cast_nullable_to_non_nullable
as List<OrdenDetalleItem>,pagos: null == pagos ? _self.pagos : pagos // ignore: cast_nullable_to_non_nullable
as List<PagoItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [Orden].
extension OrdenPatterns on Orden {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Orden value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Orden() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Orden value)  $default,){
final _that = this;
switch (_that) {
case _Orden():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Orden value)?  $default,){
final _that = this;
switch (_that) {
case _Orden() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String numero,  String estado,  double total,  double pagado,  double saldo,  int? pacienteId,  String? pacienteNombre,  String? pacienteCodigo,  String? citaInicio,  String? codigoReserva,  String? creadaAt,  List<OrdenDetalleItem> detalles,  List<PagoItem> pagos)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Orden() when $default != null:
return $default(_that.id,_that.numero,_that.estado,_that.total,_that.pagado,_that.saldo,_that.pacienteId,_that.pacienteNombre,_that.pacienteCodigo,_that.citaInicio,_that.codigoReserva,_that.creadaAt,_that.detalles,_that.pagos);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String numero,  String estado,  double total,  double pagado,  double saldo,  int? pacienteId,  String? pacienteNombre,  String? pacienteCodigo,  String? citaInicio,  String? codigoReserva,  String? creadaAt,  List<OrdenDetalleItem> detalles,  List<PagoItem> pagos)  $default,) {final _that = this;
switch (_that) {
case _Orden():
return $default(_that.id,_that.numero,_that.estado,_that.total,_that.pagado,_that.saldo,_that.pacienteId,_that.pacienteNombre,_that.pacienteCodigo,_that.citaInicio,_that.codigoReserva,_that.creadaAt,_that.detalles,_that.pagos);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String numero,  String estado,  double total,  double pagado,  double saldo,  int? pacienteId,  String? pacienteNombre,  String? pacienteCodigo,  String? citaInicio,  String? codigoReserva,  String? creadaAt,  List<OrdenDetalleItem> detalles,  List<PagoItem> pagos)?  $default,) {final _that = this;
switch (_that) {
case _Orden() when $default != null:
return $default(_that.id,_that.numero,_that.estado,_that.total,_that.pagado,_that.saldo,_that.pacienteId,_that.pacienteNombre,_that.pacienteCodigo,_that.citaInicio,_that.codigoReserva,_that.creadaAt,_that.detalles,_that.pagos);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Orden implements Orden {
  const _Orden({required this.id, required this.numero, required this.estado, required this.total, required this.pagado, required this.saldo, this.pacienteId, this.pacienteNombre, this.pacienteCodigo, this.citaInicio, this.codigoReserva, this.creadaAt,  List<OrdenDetalleItem> detalles = const <OrdenDetalleItem>[],  List<PagoItem> pagos = const <PagoItem>[]}): _detalles = detalles,_pagos = pagos;
  factory _Orden.fromJson(Map<String, dynamic> json) => _$OrdenFromJson(json);

@override final  int id;
@override final  String numero;
@override final  String estado;
@override final  double total;
@override final  double pagado;
@override final  double saldo;
@override final  int? pacienteId;
@override final  String? pacienteNombre;
@override final  String? pacienteCodigo;
@override final  String? citaInicio;
@override final  String? codigoReserva;
@override final  String? creadaAt;
 final  List<OrdenDetalleItem> _detalles;
@override@JsonKey() List<OrdenDetalleItem> get detalles {
  if (_detalles is EqualUnmodifiableListView) return _detalles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_detalles);
}

 final  List<PagoItem> _pagos;
@override@JsonKey() List<PagoItem> get pagos {
  if (_pagos is EqualUnmodifiableListView) return _pagos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pagos);
}


/// Create a copy of Orden
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrdenCopyWith<_Orden> get copyWith => __$OrdenCopyWithImpl<_Orden>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrdenToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Orden&&(identical(other.id, id) || other.id == id)&&(identical(other.numero, numero) || other.numero == numero)&&(identical(other.estado, estado) || other.estado == estado)&&(identical(other.total, total) || other.total == total)&&(identical(other.pagado, pagado) || other.pagado == pagado)&&(identical(other.saldo, saldo) || other.saldo == saldo)&&(identical(other.pacienteId, pacienteId) || other.pacienteId == pacienteId)&&(identical(other.pacienteNombre, pacienteNombre) || other.pacienteNombre == pacienteNombre)&&(identical(other.pacienteCodigo, pacienteCodigo) || other.pacienteCodigo == pacienteCodigo)&&(identical(other.citaInicio, citaInicio) || other.citaInicio == citaInicio)&&(identical(other.codigoReserva, codigoReserva) || other.codigoReserva == codigoReserva)&&(identical(other.creadaAt, creadaAt) || other.creadaAt == creadaAt)&&const DeepCollectionEquality().equals(other.detalles, _detalles)&&const DeepCollectionEquality().equals(other.pagos, _pagos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,numero,estado,total,pagado,saldo,pacienteId,pacienteNombre,pacienteCodigo,citaInicio,codigoReserva,creadaAt,const DeepCollectionEquality().hash(_detalles),const DeepCollectionEquality().hash(_pagos));
}

@override
String toString() {
    return 'Orden(id: $id, numero: $numero, estado: $estado, total: $total, pagado: $pagado, saldo: $saldo, pacienteId: $pacienteId, pacienteNombre: $pacienteNombre, pacienteCodigo: $pacienteCodigo, citaInicio: $citaInicio, codigoReserva: $codigoReserva, creadaAt: $creadaAt, detalles: $detalles, pagos: $pagos)';
}


}

/// @nodoc
abstract mixin class _$OrdenCopyWith<$Res> implements $OrdenCopyWith<$Res> {
  factory _$OrdenCopyWith(_Orden value, $Res Function(_Orden) _then) = __$OrdenCopyWithImpl;
@override @useResult
$Res call({
 int id, String numero, String estado, double total, double pagado, double saldo, int? pacienteId, String? pacienteNombre, String? pacienteCodigo, String? citaInicio, String? codigoReserva, String? creadaAt, List<OrdenDetalleItem> detalles, List<PagoItem> pagos
});




}
/// @nodoc
class __$OrdenCopyWithImpl<$Res>
    implements _$OrdenCopyWith<$Res> {
  __$OrdenCopyWithImpl(this._self, this._then);

  final _Orden _self;
  final $Res Function(_Orden) _then;

/// Create a copy of Orden
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? numero = null,Object? estado = null,Object? total = null,Object? pagado = null,Object? saldo = null,Object? pacienteId = freezed,Object? pacienteNombre = freezed,Object? pacienteCodigo = freezed,Object? citaInicio = freezed,Object? codigoReserva = freezed,Object? creadaAt = freezed,Object? detalles = null,Object? pagos = null,}) {
  return _then(_Orden(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,numero: null == numero ? _self.numero : numero // ignore: cast_nullable_to_non_nullable
as String,estado: null == estado ? _self.estado : estado // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,pagado: null == pagado ? _self.pagado : pagado // ignore: cast_nullable_to_non_nullable
as double,saldo: null == saldo ? _self.saldo : saldo // ignore: cast_nullable_to_non_nullable
as double,pacienteId: freezed == pacienteId ? _self.pacienteId : pacienteId // ignore: cast_nullable_to_non_nullable
as int?,pacienteNombre: freezed == pacienteNombre ? _self.pacienteNombre : pacienteNombre // ignore: cast_nullable_to_non_nullable
as String?,pacienteCodigo: freezed == pacienteCodigo ? _self.pacienteCodigo : pacienteCodigo // ignore: cast_nullable_to_non_nullable
as String?,citaInicio: freezed == citaInicio ? _self.citaInicio : citaInicio // ignore: cast_nullable_to_non_nullable
as String?,codigoReserva: freezed == codigoReserva ? _self.codigoReserva : codigoReserva // ignore: cast_nullable_to_non_nullable
as String?,creadaAt: freezed == creadaAt ? _self.creadaAt : creadaAt // ignore: cast_nullable_to_non_nullable
as String?,detalles: null == detalles ? _self._detalles : detalles // ignore: cast_nullable_to_non_nullable
as List<OrdenDetalleItem>,pagos: null == pagos ? _self._pagos : pagos // ignore: cast_nullable_to_non_nullable
as List<PagoItem>,
  ));
}


}

// dart format on
