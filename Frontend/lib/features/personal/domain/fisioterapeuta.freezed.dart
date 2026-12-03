// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fisioterapeuta.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FisioterapeutaItem {

 int get id; String get nombre; String? get biografia; String? get fotoUrl; String? get color; bool get atiendeDomicilio; bool get aceptaReservaOnline; bool get activo; List<String> get especialidades; List<int> get servicios; double get recargoEleccion;
/// Create a copy of FisioterapeutaItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FisioterapeutaItemCopyWith<FisioterapeutaItem> get copyWith => _$FisioterapeutaItemCopyWithImpl<FisioterapeutaItem>(this as FisioterapeutaItem, _$identity);

  /// Serializes this FisioterapeutaItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FisioterapeutaItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FisioterapeutaItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nombre, _this.nombre) || other.nombre == _this.nombre)&&(identical(other.biografia, _this.biografia) || other.biografia == _this.biografia)&&(identical(other.fotoUrl, _this.fotoUrl) || other.fotoUrl == _this.fotoUrl)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.atiendeDomicilio, _this.atiendeDomicilio) || other.atiendeDomicilio == _this.atiendeDomicilio)&&(identical(other.aceptaReservaOnline, _this.aceptaReservaOnline) || other.aceptaReservaOnline == _this.aceptaReservaOnline)&&(identical(other.activo, _this.activo) || other.activo == _this.activo)&&const DeepCollectionEquality().equals(other.especialidades, _this.especialidades)&&const DeepCollectionEquality().equals(other.servicios, _this.servicios)&&(identical(other.recargoEleccion, _this.recargoEleccion) || other.recargoEleccion == _this.recargoEleccion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FisioterapeutaItem;
  return Object.hash(runtimeType,_this.id,_this.nombre,_this.biografia,_this.fotoUrl,_this.color,_this.atiendeDomicilio,_this.aceptaReservaOnline,_this.activo,const DeepCollectionEquality().hash(_this.especialidades),const DeepCollectionEquality().hash(_this.servicios),_this.recargoEleccion);
}

@override
String toString() {
  final _this = this as FisioterapeutaItem;
  return 'FisioterapeutaItem(id: ${_this.id}, nombre: ${_this.nombre}, biografia: ${_this.biografia}, fotoUrl: ${_this.fotoUrl}, color: ${_this.color}, atiendeDomicilio: ${_this.atiendeDomicilio}, aceptaReservaOnline: ${_this.aceptaReservaOnline}, activo: ${_this.activo}, especialidades: ${_this.especialidades}, servicios: ${_this.servicios}, recargoEleccion: ${_this.recargoEleccion})';
}


}

/// @nodoc
abstract mixin class $FisioterapeutaItemCopyWith<$Res>  {
  factory $FisioterapeutaItemCopyWith(FisioterapeutaItem value, $Res Function(FisioterapeutaItem) _then) = _$FisioterapeutaItemCopyWithImpl;
@useResult
$Res call({
 int id, String nombre, String? biografia, String? fotoUrl, String? color, bool atiendeDomicilio, bool aceptaReservaOnline, bool activo, List<String> especialidades, List<int> servicios, double recargoEleccion
});




}
/// @nodoc
class _$FisioterapeutaItemCopyWithImpl<$Res>
    implements $FisioterapeutaItemCopyWith<$Res> {
  _$FisioterapeutaItemCopyWithImpl(this._self, this._then);

  final FisioterapeutaItem _self;
  final $Res Function(FisioterapeutaItem) _then;

/// Create a copy of FisioterapeutaItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nombre = null,Object? biografia = freezed,Object? fotoUrl = freezed,Object? color = freezed,Object? atiendeDomicilio = null,Object? aceptaReservaOnline = null,Object? activo = null,Object? especialidades = null,Object? servicios = null,Object? recargoEleccion = null,}) {
  return _then(FisioterapeutaItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,biografia: freezed == biografia ? _self.biografia : biografia // ignore: cast_nullable_to_non_nullable
as String?,fotoUrl: freezed == fotoUrl ? _self.fotoUrl : fotoUrl // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,atiendeDomicilio: null == atiendeDomicilio ? _self.atiendeDomicilio : atiendeDomicilio // ignore: cast_nullable_to_non_nullable
as bool,aceptaReservaOnline: null == aceptaReservaOnline ? _self.aceptaReservaOnline : aceptaReservaOnline // ignore: cast_nullable_to_non_nullable
as bool,activo: null == activo ? _self.activo : activo // ignore: cast_nullable_to_non_nullable
as bool,especialidades: null == especialidades ? _self.especialidades : especialidades // ignore: cast_nullable_to_non_nullable
as List<String>,servicios: null == servicios ? _self.servicios : servicios // ignore: cast_nullable_to_non_nullable
as List<int>,recargoEleccion: null == recargoEleccion ? _self.recargoEleccion : recargoEleccion // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [FisioterapeutaItem].
extension FisioterapeutaItemPatterns on FisioterapeutaItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FisioterapeutaItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FisioterapeutaItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FisioterapeutaItem value)  $default,){
final _that = this;
switch (_that) {
case _FisioterapeutaItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FisioterapeutaItem value)?  $default,){
final _that = this;
switch (_that) {
case _FisioterapeutaItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String nombre,  String? biografia,  String? fotoUrl,  String? color,  bool atiendeDomicilio,  bool aceptaReservaOnline,  bool activo,  List<String> especialidades,  List<int> servicios,  double recargoEleccion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FisioterapeutaItem() when $default != null:
return $default(_that.id,_that.nombre,_that.biografia,_that.fotoUrl,_that.color,_that.atiendeDomicilio,_that.aceptaReservaOnline,_that.activo,_that.especialidades,_that.servicios,_that.recargoEleccion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String nombre,  String? biografia,  String? fotoUrl,  String? color,  bool atiendeDomicilio,  bool aceptaReservaOnline,  bool activo,  List<String> especialidades,  List<int> servicios,  double recargoEleccion)  $default,) {final _that = this;
switch (_that) {
case _FisioterapeutaItem():
return $default(_that.id,_that.nombre,_that.biografia,_that.fotoUrl,_that.color,_that.atiendeDomicilio,_that.aceptaReservaOnline,_that.activo,_that.especialidades,_that.servicios,_that.recargoEleccion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String nombre,  String? biografia,  String? fotoUrl,  String? color,  bool atiendeDomicilio,  bool aceptaReservaOnline,  bool activo,  List<String> especialidades,  List<int> servicios,  double recargoEleccion)?  $default,) {final _that = this;
switch (_that) {
case _FisioterapeutaItem() when $default != null:
return $default(_that.id,_that.nombre,_that.biografia,_that.fotoUrl,_that.color,_that.atiendeDomicilio,_that.aceptaReservaOnline,_that.activo,_that.especialidades,_that.servicios,_that.recargoEleccion);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FisioterapeutaItem implements FisioterapeutaItem {
  const _FisioterapeutaItem({required this.id, required this.nombre, this.biografia, this.fotoUrl, this.color, this.atiendeDomicilio = false, this.aceptaReservaOnline = true, this.activo = true,  List<String> especialidades = const <String>[],  List<int> servicios = const <int>[], this.recargoEleccion = 0}): _especialidades = especialidades,_servicios = servicios;
  factory _FisioterapeutaItem.fromJson(Map<String, dynamic> json) => _$FisioterapeutaItemFromJson(json);

@override final  int id;
@override final  String nombre;
@override final  String? biografia;
@override final  String? fotoUrl;
@override final  String? color;
@override@JsonKey() final  bool atiendeDomicilio;
@override@JsonKey() final  bool aceptaReservaOnline;
@override@JsonKey() final  bool activo;
 final  List<String> _especialidades;
@override@JsonKey() List<String> get especialidades {
  if (_especialidades is EqualUnmodifiableListView) return _especialidades;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_especialidades);
}

 final  List<int> _servicios;
@override@JsonKey() List<int> get servicios {
  if (_servicios is EqualUnmodifiableListView) return _servicios;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_servicios);
}

@override@JsonKey() final  double recargoEleccion;

/// Create a copy of FisioterapeutaItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FisioterapeutaItemCopyWith<_FisioterapeutaItem> get copyWith => __$FisioterapeutaItemCopyWithImpl<_FisioterapeutaItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FisioterapeutaItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FisioterapeutaItem&&(identical(other.id, id) || other.id == id)&&(identical(other.nombre, nombre) || other.nombre == nombre)&&(identical(other.biografia, biografia) || other.biografia == biografia)&&(identical(other.fotoUrl, fotoUrl) || other.fotoUrl == fotoUrl)&&(identical(other.color, color) || other.color == color)&&(identical(other.atiendeDomicilio, atiendeDomicilio) || other.atiendeDomicilio == atiendeDomicilio)&&(identical(other.aceptaReservaOnline, aceptaReservaOnline) || other.aceptaReservaOnline == aceptaReservaOnline)&&(identical(other.activo, activo) || other.activo == activo)&&const DeepCollectionEquality().equals(other.especialidades, _especialidades)&&const DeepCollectionEquality().equals(other.servicios, _servicios)&&(identical(other.recargoEleccion, recargoEleccion) || other.recargoEleccion == recargoEleccion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nombre,biografia,fotoUrl,color,atiendeDomicilio,aceptaReservaOnline,activo,const DeepCollectionEquality().hash(_especialidades),const DeepCollectionEquality().hash(_servicios),recargoEleccion);
}

@override
String toString() {
    return 'FisioterapeutaItem(id: $id, nombre: $nombre, biografia: $biografia, fotoUrl: $fotoUrl, color: $color, atiendeDomicilio: $atiendeDomicilio, aceptaReservaOnline: $aceptaReservaOnline, activo: $activo, especialidades: $especialidades, servicios: $servicios, recargoEleccion: $recargoEleccion)';
}


}

/// @nodoc
abstract mixin class _$FisioterapeutaItemCopyWith<$Res> implements $FisioterapeutaItemCopyWith<$Res> {
  factory _$FisioterapeutaItemCopyWith(_FisioterapeutaItem value, $Res Function(_FisioterapeutaItem) _then) = __$FisioterapeutaItemCopyWithImpl;
@override @useResult
$Res call({
 int id, String nombre, String? biografia, String? fotoUrl, String? color, bool atiendeDomicilio, bool aceptaReservaOnline, bool activo, List<String> especialidades, List<int> servicios, double recargoEleccion
});




}
/// @nodoc
class __$FisioterapeutaItemCopyWithImpl<$Res>
    implements _$FisioterapeutaItemCopyWith<$Res> {
  __$FisioterapeutaItemCopyWithImpl(this._self, this._then);

  final _FisioterapeutaItem _self;
  final $Res Function(_FisioterapeutaItem) _then;

/// Create a copy of FisioterapeutaItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nombre = null,Object? biografia = freezed,Object? fotoUrl = freezed,Object? color = freezed,Object? atiendeDomicilio = null,Object? aceptaReservaOnline = null,Object? activo = null,Object? especialidades = null,Object? servicios = null,Object? recargoEleccion = null,}) {
  return _then(_FisioterapeutaItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,biografia: freezed == biografia ? _self.biografia : biografia // ignore: cast_nullable_to_non_nullable
as String?,fotoUrl: freezed == fotoUrl ? _self.fotoUrl : fotoUrl // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,atiendeDomicilio: null == atiendeDomicilio ? _self.atiendeDomicilio : atiendeDomicilio // ignore: cast_nullable_to_non_nullable
as bool,aceptaReservaOnline: null == aceptaReservaOnline ? _self.aceptaReservaOnline : aceptaReservaOnline // ignore: cast_nullable_to_non_nullable
as bool,activo: null == activo ? _self.activo : activo // ignore: cast_nullable_to_non_nullable
as bool,especialidades: null == especialidades ? _self._especialidades : especialidades // ignore: cast_nullable_to_non_nullable
as List<String>,servicios: null == servicios ? _self._servicios : servicios // ignore: cast_nullable_to_non_nullable
as List<int>,recargoEleccion: null == recargoEleccion ? _self.recargoEleccion : recargoEleccion // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$DescansoItem {

 String get horaInicio; String get horaFin; String? get descripcion;
/// Create a copy of DescansoItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DescansoItemCopyWith<DescansoItem> get copyWith => _$DescansoItemCopyWithImpl<DescansoItem>(this as DescansoItem, _$identity);

  /// Serializes this DescansoItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DescansoItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DescansoItem&&(identical(other.horaInicio, _this.horaInicio) || other.horaInicio == _this.horaInicio)&&(identical(other.horaFin, _this.horaFin) || other.horaFin == _this.horaFin)&&(identical(other.descripcion, _this.descripcion) || other.descripcion == _this.descripcion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DescansoItem;
  return Object.hash(runtimeType,_this.horaInicio,_this.horaFin,_this.descripcion);
}

@override
String toString() {
  final _this = this as DescansoItem;
  return 'DescansoItem(horaInicio: ${_this.horaInicio}, horaFin: ${_this.horaFin}, descripcion: ${_this.descripcion})';
}


}

/// @nodoc
abstract mixin class $DescansoItemCopyWith<$Res>  {
  factory $DescansoItemCopyWith(DescansoItem value, $Res Function(DescansoItem) _then) = _$DescansoItemCopyWithImpl;
@useResult
$Res call({
 String horaInicio, String horaFin, String? descripcion
});




}
/// @nodoc
class _$DescansoItemCopyWithImpl<$Res>
    implements $DescansoItemCopyWith<$Res> {
  _$DescansoItemCopyWithImpl(this._self, this._then);

  final DescansoItem _self;
  final $Res Function(DescansoItem) _then;

/// Create a copy of DescansoItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? horaInicio = null,Object? horaFin = null,Object? descripcion = freezed,}) {
  return _then(DescansoItem(
horaInicio: null == horaInicio ? _self.horaInicio : horaInicio // ignore: cast_nullable_to_non_nullable
as String,horaFin: null == horaFin ? _self.horaFin : horaFin // ignore: cast_nullable_to_non_nullable
as String,descripcion: freezed == descripcion ? _self.descripcion : descripcion // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DescansoItem].
extension DescansoItemPatterns on DescansoItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DescansoItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DescansoItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DescansoItem value)  $default,){
final _that = this;
switch (_that) {
case _DescansoItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DescansoItem value)?  $default,){
final _that = this;
switch (_that) {
case _DescansoItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String horaInicio,  String horaFin,  String? descripcion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DescansoItem() when $default != null:
return $default(_that.horaInicio,_that.horaFin,_that.descripcion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String horaInicio,  String horaFin,  String? descripcion)  $default,) {final _that = this;
switch (_that) {
case _DescansoItem():
return $default(_that.horaInicio,_that.horaFin,_that.descripcion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String horaInicio,  String horaFin,  String? descripcion)?  $default,) {final _that = this;
switch (_that) {
case _DescansoItem() when $default != null:
return $default(_that.horaInicio,_that.horaFin,_that.descripcion);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DescansoItem implements DescansoItem {
  const _DescansoItem({required this.horaInicio, required this.horaFin, this.descripcion});
  factory _DescansoItem.fromJson(Map<String, dynamic> json) => _$DescansoItemFromJson(json);

@override final  String horaInicio;
@override final  String horaFin;
@override final  String? descripcion;

/// Create a copy of DescansoItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DescansoItemCopyWith<_DescansoItem> get copyWith => __$DescansoItemCopyWithImpl<_DescansoItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DescansoItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DescansoItem&&(identical(other.horaInicio, horaInicio) || other.horaInicio == horaInicio)&&(identical(other.horaFin, horaFin) || other.horaFin == horaFin)&&(identical(other.descripcion, descripcion) || other.descripcion == descripcion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,horaInicio,horaFin,descripcion);
}

@override
String toString() {
    return 'DescansoItem(horaInicio: $horaInicio, horaFin: $horaFin, descripcion: $descripcion)';
}


}

/// @nodoc
abstract mixin class _$DescansoItemCopyWith<$Res> implements $DescansoItemCopyWith<$Res> {
  factory _$DescansoItemCopyWith(_DescansoItem value, $Res Function(_DescansoItem) _then) = __$DescansoItemCopyWithImpl;
@override @useResult
$Res call({
 String horaInicio, String horaFin, String? descripcion
});




}
/// @nodoc
class __$DescansoItemCopyWithImpl<$Res>
    implements _$DescansoItemCopyWith<$Res> {
  __$DescansoItemCopyWithImpl(this._self, this._then);

  final _DescansoItem _self;
  final $Res Function(_DescansoItem) _then;

/// Create a copy of DescansoItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? horaInicio = null,Object? horaFin = null,Object? descripcion = freezed,}) {
  return _then(_DescansoItem(
horaInicio: null == horaInicio ? _self.horaInicio : horaInicio // ignore: cast_nullable_to_non_nullable
as String,horaFin: null == horaFin ? _self.horaFin : horaFin // ignore: cast_nullable_to_non_nullable
as String,descripcion: freezed == descripcion ? _self.descripcion : descripcion // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BloqueHorarioItem {

 int get diaSemana; String get horaInicio; String get horaFin; List<DescansoItem> get descansos;
/// Create a copy of BloqueHorarioItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BloqueHorarioItemCopyWith<BloqueHorarioItem> get copyWith => _$BloqueHorarioItemCopyWithImpl<BloqueHorarioItem>(this as BloqueHorarioItem, _$identity);

  /// Serializes this BloqueHorarioItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BloqueHorarioItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BloqueHorarioItem&&(identical(other.diaSemana, _this.diaSemana) || other.diaSemana == _this.diaSemana)&&(identical(other.horaInicio, _this.horaInicio) || other.horaInicio == _this.horaInicio)&&(identical(other.horaFin, _this.horaFin) || other.horaFin == _this.horaFin)&&const DeepCollectionEquality().equals(other.descansos, _this.descansos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BloqueHorarioItem;
  return Object.hash(runtimeType,_this.diaSemana,_this.horaInicio,_this.horaFin,const DeepCollectionEquality().hash(_this.descansos));
}

@override
String toString() {
  final _this = this as BloqueHorarioItem;
  return 'BloqueHorarioItem(diaSemana: ${_this.diaSemana}, horaInicio: ${_this.horaInicio}, horaFin: ${_this.horaFin}, descansos: ${_this.descansos})';
}


}

/// @nodoc
abstract mixin class $BloqueHorarioItemCopyWith<$Res>  {
  factory $BloqueHorarioItemCopyWith(BloqueHorarioItem value, $Res Function(BloqueHorarioItem) _then) = _$BloqueHorarioItemCopyWithImpl;
@useResult
$Res call({
 int diaSemana, String horaInicio, String horaFin, List<DescansoItem> descansos
});




}
/// @nodoc
class _$BloqueHorarioItemCopyWithImpl<$Res>
    implements $BloqueHorarioItemCopyWith<$Res> {
  _$BloqueHorarioItemCopyWithImpl(this._self, this._then);

  final BloqueHorarioItem _self;
  final $Res Function(BloqueHorarioItem) _then;

/// Create a copy of BloqueHorarioItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? diaSemana = null,Object? horaInicio = null,Object? horaFin = null,Object? descansos = null,}) {
  return _then(BloqueHorarioItem(
diaSemana: null == diaSemana ? _self.diaSemana : diaSemana // ignore: cast_nullable_to_non_nullable
as int,horaInicio: null == horaInicio ? _self.horaInicio : horaInicio // ignore: cast_nullable_to_non_nullable
as String,horaFin: null == horaFin ? _self.horaFin : horaFin // ignore: cast_nullable_to_non_nullable
as String,descansos: null == descansos ? _self.descansos : descansos // ignore: cast_nullable_to_non_nullable
as List<DescansoItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [BloqueHorarioItem].
extension BloqueHorarioItemPatterns on BloqueHorarioItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BloqueHorarioItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BloqueHorarioItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BloqueHorarioItem value)  $default,){
final _that = this;
switch (_that) {
case _BloqueHorarioItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BloqueHorarioItem value)?  $default,){
final _that = this;
switch (_that) {
case _BloqueHorarioItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int diaSemana,  String horaInicio,  String horaFin,  List<DescansoItem> descansos)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BloqueHorarioItem() when $default != null:
return $default(_that.diaSemana,_that.horaInicio,_that.horaFin,_that.descansos);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int diaSemana,  String horaInicio,  String horaFin,  List<DescansoItem> descansos)  $default,) {final _that = this;
switch (_that) {
case _BloqueHorarioItem():
return $default(_that.diaSemana,_that.horaInicio,_that.horaFin,_that.descansos);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int diaSemana,  String horaInicio,  String horaFin,  List<DescansoItem> descansos)?  $default,) {final _that = this;
switch (_that) {
case _BloqueHorarioItem() when $default != null:
return $default(_that.diaSemana,_that.horaInicio,_that.horaFin,_that.descansos);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BloqueHorarioItem implements BloqueHorarioItem {
  const _BloqueHorarioItem({required this.diaSemana, required this.horaInicio, required this.horaFin,  List<DescansoItem> descansos = const <DescansoItem>[]}): _descansos = descansos;
  factory _BloqueHorarioItem.fromJson(Map<String, dynamic> json) => _$BloqueHorarioItemFromJson(json);

@override final  int diaSemana;
@override final  String horaInicio;
@override final  String horaFin;
 final  List<DescansoItem> _descansos;
@override@JsonKey() List<DescansoItem> get descansos {
  if (_descansos is EqualUnmodifiableListView) return _descansos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_descansos);
}


/// Create a copy of BloqueHorarioItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BloqueHorarioItemCopyWith<_BloqueHorarioItem> get copyWith => __$BloqueHorarioItemCopyWithImpl<_BloqueHorarioItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BloqueHorarioItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BloqueHorarioItem&&(identical(other.diaSemana, diaSemana) || other.diaSemana == diaSemana)&&(identical(other.horaInicio, horaInicio) || other.horaInicio == horaInicio)&&(identical(other.horaFin, horaFin) || other.horaFin == horaFin)&&const DeepCollectionEquality().equals(other.descansos, _descansos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,diaSemana,horaInicio,horaFin,const DeepCollectionEquality().hash(_descansos));
}

@override
String toString() {
    return 'BloqueHorarioItem(diaSemana: $diaSemana, horaInicio: $horaInicio, horaFin: $horaFin, descansos: $descansos)';
}


}

/// @nodoc
abstract mixin class _$BloqueHorarioItemCopyWith<$Res> implements $BloqueHorarioItemCopyWith<$Res> {
  factory _$BloqueHorarioItemCopyWith(_BloqueHorarioItem value, $Res Function(_BloqueHorarioItem) _then) = __$BloqueHorarioItemCopyWithImpl;
@override @useResult
$Res call({
 int diaSemana, String horaInicio, String horaFin, List<DescansoItem> descansos
});




}
/// @nodoc
class __$BloqueHorarioItemCopyWithImpl<$Res>
    implements _$BloqueHorarioItemCopyWith<$Res> {
  __$BloqueHorarioItemCopyWithImpl(this._self, this._then);

  final _BloqueHorarioItem _self;
  final $Res Function(_BloqueHorarioItem) _then;

/// Create a copy of BloqueHorarioItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? diaSemana = null,Object? horaInicio = null,Object? horaFin = null,Object? descansos = null,}) {
  return _then(_BloqueHorarioItem(
diaSemana: null == diaSemana ? _self.diaSemana : diaSemana // ignore: cast_nullable_to_non_nullable
as int,horaInicio: null == horaInicio ? _self.horaInicio : horaInicio // ignore: cast_nullable_to_non_nullable
as String,horaFin: null == horaFin ? _self.horaFin : horaFin // ignore: cast_nullable_to_non_nullable
as String,descansos: null == descansos ? _self._descansos : descansos // ignore: cast_nullable_to_non_nullable
as List<DescansoItem>,
  ));
}


}


/// @nodoc
mixin _$AusenciaItem {

 int get id; int get fisioterapeutaId; int get tipoAusenciaId; String get inicio; String get fin; String? get motivo; String get estado;
/// Create a copy of AusenciaItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AusenciaItemCopyWith<AusenciaItem> get copyWith => _$AusenciaItemCopyWithImpl<AusenciaItem>(this as AusenciaItem, _$identity);

  /// Serializes this AusenciaItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AusenciaItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AusenciaItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.fisioterapeutaId, _this.fisioterapeutaId) || other.fisioterapeutaId == _this.fisioterapeutaId)&&(identical(other.tipoAusenciaId, _this.tipoAusenciaId) || other.tipoAusenciaId == _this.tipoAusenciaId)&&(identical(other.inicio, _this.inicio) || other.inicio == _this.inicio)&&(identical(other.fin, _this.fin) || other.fin == _this.fin)&&(identical(other.motivo, _this.motivo) || other.motivo == _this.motivo)&&(identical(other.estado, _this.estado) || other.estado == _this.estado));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AusenciaItem;
  return Object.hash(runtimeType,_this.id,_this.fisioterapeutaId,_this.tipoAusenciaId,_this.inicio,_this.fin,_this.motivo,_this.estado);
}

@override
String toString() {
  final _this = this as AusenciaItem;
  return 'AusenciaItem(id: ${_this.id}, fisioterapeutaId: ${_this.fisioterapeutaId}, tipoAusenciaId: ${_this.tipoAusenciaId}, inicio: ${_this.inicio}, fin: ${_this.fin}, motivo: ${_this.motivo}, estado: ${_this.estado})';
}


}

/// @nodoc
abstract mixin class $AusenciaItemCopyWith<$Res>  {
  factory $AusenciaItemCopyWith(AusenciaItem value, $Res Function(AusenciaItem) _then) = _$AusenciaItemCopyWithImpl;
@useResult
$Res call({
 int id, int fisioterapeutaId, int tipoAusenciaId, String inicio, String fin, String? motivo, String estado
});




}
/// @nodoc
class _$AusenciaItemCopyWithImpl<$Res>
    implements $AusenciaItemCopyWith<$Res> {
  _$AusenciaItemCopyWithImpl(this._self, this._then);

  final AusenciaItem _self;
  final $Res Function(AusenciaItem) _then;

/// Create a copy of AusenciaItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fisioterapeutaId = null,Object? tipoAusenciaId = null,Object? inicio = null,Object? fin = null,Object? motivo = freezed,Object? estado = null,}) {
  return _then(AusenciaItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,fisioterapeutaId: null == fisioterapeutaId ? _self.fisioterapeutaId : fisioterapeutaId // ignore: cast_nullable_to_non_nullable
as int,tipoAusenciaId: null == tipoAusenciaId ? _self.tipoAusenciaId : tipoAusenciaId // ignore: cast_nullable_to_non_nullable
as int,inicio: null == inicio ? _self.inicio : inicio // ignore: cast_nullable_to_non_nullable
as String,fin: null == fin ? _self.fin : fin // ignore: cast_nullable_to_non_nullable
as String,motivo: freezed == motivo ? _self.motivo : motivo // ignore: cast_nullable_to_non_nullable
as String?,estado: null == estado ? _self.estado : estado // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AusenciaItem].
extension AusenciaItemPatterns on AusenciaItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AusenciaItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AusenciaItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AusenciaItem value)  $default,){
final _that = this;
switch (_that) {
case _AusenciaItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AusenciaItem value)?  $default,){
final _that = this;
switch (_that) {
case _AusenciaItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int fisioterapeutaId,  int tipoAusenciaId,  String inicio,  String fin,  String? motivo,  String estado)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AusenciaItem() when $default != null:
return $default(_that.id,_that.fisioterapeutaId,_that.tipoAusenciaId,_that.inicio,_that.fin,_that.motivo,_that.estado);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int fisioterapeutaId,  int tipoAusenciaId,  String inicio,  String fin,  String? motivo,  String estado)  $default,) {final _that = this;
switch (_that) {
case _AusenciaItem():
return $default(_that.id,_that.fisioterapeutaId,_that.tipoAusenciaId,_that.inicio,_that.fin,_that.motivo,_that.estado);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int fisioterapeutaId,  int tipoAusenciaId,  String inicio,  String fin,  String? motivo,  String estado)?  $default,) {final _that = this;
switch (_that) {
case _AusenciaItem() when $default != null:
return $default(_that.id,_that.fisioterapeutaId,_that.tipoAusenciaId,_that.inicio,_that.fin,_that.motivo,_that.estado);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AusenciaItem implements AusenciaItem {
  const _AusenciaItem({required this.id, required this.fisioterapeutaId, required this.tipoAusenciaId, required this.inicio, required this.fin, this.motivo, required this.estado});
  factory _AusenciaItem.fromJson(Map<String, dynamic> json) => _$AusenciaItemFromJson(json);

@override final  int id;
@override final  int fisioterapeutaId;
@override final  int tipoAusenciaId;
@override final  String inicio;
@override final  String fin;
@override final  String? motivo;
@override final  String estado;

/// Create a copy of AusenciaItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AusenciaItemCopyWith<_AusenciaItem> get copyWith => __$AusenciaItemCopyWithImpl<_AusenciaItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AusenciaItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AusenciaItem&&(identical(other.id, id) || other.id == id)&&(identical(other.fisioterapeutaId, fisioterapeutaId) || other.fisioterapeutaId == fisioterapeutaId)&&(identical(other.tipoAusenciaId, tipoAusenciaId) || other.tipoAusenciaId == tipoAusenciaId)&&(identical(other.inicio, inicio) || other.inicio == inicio)&&(identical(other.fin, fin) || other.fin == fin)&&(identical(other.motivo, motivo) || other.motivo == motivo)&&(identical(other.estado, estado) || other.estado == estado));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,fisioterapeutaId,tipoAusenciaId,inicio,fin,motivo,estado);
}

@override
String toString() {
    return 'AusenciaItem(id: $id, fisioterapeutaId: $fisioterapeutaId, tipoAusenciaId: $tipoAusenciaId, inicio: $inicio, fin: $fin, motivo: $motivo, estado: $estado)';
}


}

/// @nodoc
abstract mixin class _$AusenciaItemCopyWith<$Res> implements $AusenciaItemCopyWith<$Res> {
  factory _$AusenciaItemCopyWith(_AusenciaItem value, $Res Function(_AusenciaItem) _then) = __$AusenciaItemCopyWithImpl;
@override @useResult
$Res call({
 int id, int fisioterapeutaId, int tipoAusenciaId, String inicio, String fin, String? motivo, String estado
});




}
/// @nodoc
class __$AusenciaItemCopyWithImpl<$Res>
    implements _$AusenciaItemCopyWith<$Res> {
  __$AusenciaItemCopyWithImpl(this._self, this._then);

  final _AusenciaItem _self;
  final $Res Function(_AusenciaItem) _then;

/// Create a copy of AusenciaItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fisioterapeutaId = null,Object? tipoAusenciaId = null,Object? inicio = null,Object? fin = null,Object? motivo = freezed,Object? estado = null,}) {
  return _then(_AusenciaItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,fisioterapeutaId: null == fisioterapeutaId ? _self.fisioterapeutaId : fisioterapeutaId // ignore: cast_nullable_to_non_nullable
as int,tipoAusenciaId: null == tipoAusenciaId ? _self.tipoAusenciaId : tipoAusenciaId // ignore: cast_nullable_to_non_nullable
as int,inicio: null == inicio ? _self.inicio : inicio // ignore: cast_nullable_to_non_nullable
as String,fin: null == fin ? _self.fin : fin // ignore: cast_nullable_to_non_nullable
as String,motivo: freezed == motivo ? _self.motivo : motivo // ignore: cast_nullable_to_non_nullable
as String?,estado: null == estado ? _self.estado : estado // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
