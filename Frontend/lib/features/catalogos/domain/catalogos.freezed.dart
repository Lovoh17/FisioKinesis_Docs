// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalogos.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ServicioItem {

 int get id; String get nombre; String? get descripcion; int get duracionMin; bool get reservableOnline; Map<String, double> get precios;
/// Create a copy of ServicioItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServicioItemCopyWith<ServicioItem> get copyWith => _$ServicioItemCopyWithImpl<ServicioItem>(this as ServicioItem, _$identity);

  /// Serializes this ServicioItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ServicioItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServicioItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nombre, _this.nombre) || other.nombre == _this.nombre)&&(identical(other.descripcion, _this.descripcion) || other.descripcion == _this.descripcion)&&(identical(other.duracionMin, _this.duracionMin) || other.duracionMin == _this.duracionMin)&&(identical(other.reservableOnline, _this.reservableOnline) || other.reservableOnline == _this.reservableOnline)&&const DeepCollectionEquality().equals(other.precios, _this.precios));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ServicioItem;
  return Object.hash(runtimeType,_this.id,_this.nombre,_this.descripcion,_this.duracionMin,_this.reservableOnline,const DeepCollectionEquality().hash(_this.precios));
}

@override
String toString() {
  final _this = this as ServicioItem;
  return 'ServicioItem(id: ${_this.id}, nombre: ${_this.nombre}, descripcion: ${_this.descripcion}, duracionMin: ${_this.duracionMin}, reservableOnline: ${_this.reservableOnline}, precios: ${_this.precios})';
}


}

/// @nodoc
abstract mixin class $ServicioItemCopyWith<$Res>  {
  factory $ServicioItemCopyWith(ServicioItem value, $Res Function(ServicioItem) _then) = _$ServicioItemCopyWithImpl;
@useResult
$Res call({
 int id, String nombre, String? descripcion, int duracionMin, bool reservableOnline, Map<String, double> precios
});




}
/// @nodoc
class _$ServicioItemCopyWithImpl<$Res>
    implements $ServicioItemCopyWith<$Res> {
  _$ServicioItemCopyWithImpl(this._self, this._then);

  final ServicioItem _self;
  final $Res Function(ServicioItem) _then;

/// Create a copy of ServicioItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nombre = null,Object? descripcion = freezed,Object? duracionMin = null,Object? reservableOnline = null,Object? precios = null,}) {
  return _then(ServicioItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,descripcion: freezed == descripcion ? _self.descripcion : descripcion // ignore: cast_nullable_to_non_nullable
as String?,duracionMin: null == duracionMin ? _self.duracionMin : duracionMin // ignore: cast_nullable_to_non_nullable
as int,reservableOnline: null == reservableOnline ? _self.reservableOnline : reservableOnline // ignore: cast_nullable_to_non_nullable
as bool,precios: null == precios ? _self.precios : precios // ignore: cast_nullable_to_non_nullable
as Map<String, double>,
  ));
}

}


/// Adds pattern-matching-related methods to [ServicioItem].
extension ServicioItemPatterns on ServicioItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServicioItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServicioItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServicioItem value)  $default,){
final _that = this;
switch (_that) {
case _ServicioItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServicioItem value)?  $default,){
final _that = this;
switch (_that) {
case _ServicioItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String nombre,  String? descripcion,  int duracionMin,  bool reservableOnline,  Map<String, double> precios)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServicioItem() when $default != null:
return $default(_that.id,_that.nombre,_that.descripcion,_that.duracionMin,_that.reservableOnline,_that.precios);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String nombre,  String? descripcion,  int duracionMin,  bool reservableOnline,  Map<String, double> precios)  $default,) {final _that = this;
switch (_that) {
case _ServicioItem():
return $default(_that.id,_that.nombre,_that.descripcion,_that.duracionMin,_that.reservableOnline,_that.precios);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String nombre,  String? descripcion,  int duracionMin,  bool reservableOnline,  Map<String, double> precios)?  $default,) {final _that = this;
switch (_that) {
case _ServicioItem() when $default != null:
return $default(_that.id,_that.nombre,_that.descripcion,_that.duracionMin,_that.reservableOnline,_that.precios);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServicioItem implements ServicioItem {
  const _ServicioItem({required this.id, required this.nombre, this.descripcion, required this.duracionMin, this.reservableOnline = true,  Map<String, double> precios = const <String, double>{}}): _precios = precios;
  factory _ServicioItem.fromJson(Map<String, dynamic> json) => _$ServicioItemFromJson(json);

@override final  int id;
@override final  String nombre;
@override final  String? descripcion;
@override final  int duracionMin;
@override@JsonKey() final  bool reservableOnline;
 final  Map<String, double> _precios;
@override@JsonKey() Map<String, double> get precios {
  if (_precios is EqualUnmodifiableMapView) return _precios;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_precios);
}


/// Create a copy of ServicioItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServicioItemCopyWith<_ServicioItem> get copyWith => __$ServicioItemCopyWithImpl<_ServicioItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServicioItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServicioItem&&(identical(other.id, id) || other.id == id)&&(identical(other.nombre, nombre) || other.nombre == nombre)&&(identical(other.descripcion, descripcion) || other.descripcion == descripcion)&&(identical(other.duracionMin, duracionMin) || other.duracionMin == duracionMin)&&(identical(other.reservableOnline, reservableOnline) || other.reservableOnline == reservableOnline)&&const DeepCollectionEquality().equals(other.precios, _precios));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nombre,descripcion,duracionMin,reservableOnline,const DeepCollectionEquality().hash(_precios));
}

@override
String toString() {
    return 'ServicioItem(id: $id, nombre: $nombre, descripcion: $descripcion, duracionMin: $duracionMin, reservableOnline: $reservableOnline, precios: $precios)';
}


}

/// @nodoc
abstract mixin class _$ServicioItemCopyWith<$Res> implements $ServicioItemCopyWith<$Res> {
  factory _$ServicioItemCopyWith(_ServicioItem value, $Res Function(_ServicioItem) _then) = __$ServicioItemCopyWithImpl;
@override @useResult
$Res call({
 int id, String nombre, String? descripcion, int duracionMin, bool reservableOnline, Map<String, double> precios
});




}
/// @nodoc
class __$ServicioItemCopyWithImpl<$Res>
    implements _$ServicioItemCopyWith<$Res> {
  __$ServicioItemCopyWithImpl(this._self, this._then);

  final _ServicioItem _self;
  final $Res Function(_ServicioItem) _then;

/// Create a copy of ServicioItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nombre = null,Object? descripcion = freezed,Object? duracionMin = null,Object? reservableOnline = null,Object? precios = null,}) {
  return _then(_ServicioItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,descripcion: freezed == descripcion ? _self.descripcion : descripcion // ignore: cast_nullable_to_non_nullable
as String?,duracionMin: null == duracionMin ? _self.duracionMin : duracionMin // ignore: cast_nullable_to_non_nullable
as int,reservableOnline: null == reservableOnline ? _self.reservableOnline : reservableOnline // ignore: cast_nullable_to_non_nullable
as bool,precios: null == precios ? _self._precios : precios // ignore: cast_nullable_to_non_nullable
as Map<String, double>,
  ));
}


}


/// @nodoc
mixin _$ModalidadItem {

 String get codigo; String get nombre; int get bufferMin;
/// Create a copy of ModalidadItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ModalidadItemCopyWith<ModalidadItem> get copyWith => _$ModalidadItemCopyWithImpl<ModalidadItem>(this as ModalidadItem, _$identity);

  /// Serializes this ModalidadItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ModalidadItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ModalidadItem&&(identical(other.codigo, _this.codigo) || other.codigo == _this.codigo)&&(identical(other.nombre, _this.nombre) || other.nombre == _this.nombre)&&(identical(other.bufferMin, _this.bufferMin) || other.bufferMin == _this.bufferMin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ModalidadItem;
  return Object.hash(runtimeType,_this.codigo,_this.nombre,_this.bufferMin);
}

@override
String toString() {
  final _this = this as ModalidadItem;
  return 'ModalidadItem(codigo: ${_this.codigo}, nombre: ${_this.nombre}, bufferMin: ${_this.bufferMin})';
}


}

/// @nodoc
abstract mixin class $ModalidadItemCopyWith<$Res>  {
  factory $ModalidadItemCopyWith(ModalidadItem value, $Res Function(ModalidadItem) _then) = _$ModalidadItemCopyWithImpl;
@useResult
$Res call({
 String codigo, String nombre, int bufferMin
});




}
/// @nodoc
class _$ModalidadItemCopyWithImpl<$Res>
    implements $ModalidadItemCopyWith<$Res> {
  _$ModalidadItemCopyWithImpl(this._self, this._then);

  final ModalidadItem _self;
  final $Res Function(ModalidadItem) _then;

/// Create a copy of ModalidadItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? codigo = null,Object? nombre = null,Object? bufferMin = null,}) {
  return _then(ModalidadItem(
codigo: null == codigo ? _self.codigo : codigo // ignore: cast_nullable_to_non_nullable
as String,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,bufferMin: null == bufferMin ? _self.bufferMin : bufferMin // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ModalidadItem].
extension ModalidadItemPatterns on ModalidadItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ModalidadItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ModalidadItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ModalidadItem value)  $default,){
final _that = this;
switch (_that) {
case _ModalidadItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ModalidadItem value)?  $default,){
final _that = this;
switch (_that) {
case _ModalidadItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String codigo,  String nombre,  int bufferMin)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ModalidadItem() when $default != null:
return $default(_that.codigo,_that.nombre,_that.bufferMin);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String codigo,  String nombre,  int bufferMin)  $default,) {final _that = this;
switch (_that) {
case _ModalidadItem():
return $default(_that.codigo,_that.nombre,_that.bufferMin);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String codigo,  String nombre,  int bufferMin)?  $default,) {final _that = this;
switch (_that) {
case _ModalidadItem() when $default != null:
return $default(_that.codigo,_that.nombre,_that.bufferMin);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ModalidadItem implements ModalidadItem {
  const _ModalidadItem({required this.codigo, required this.nombre, required this.bufferMin});
  factory _ModalidadItem.fromJson(Map<String, dynamic> json) => _$ModalidadItemFromJson(json);

@override final  String codigo;
@override final  String nombre;
@override final  int bufferMin;

/// Create a copy of ModalidadItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ModalidadItemCopyWith<_ModalidadItem> get copyWith => __$ModalidadItemCopyWithImpl<_ModalidadItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ModalidadItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ModalidadItem&&(identical(other.codigo, codigo) || other.codigo == codigo)&&(identical(other.nombre, nombre) || other.nombre == nombre)&&(identical(other.bufferMin, bufferMin) || other.bufferMin == bufferMin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,codigo,nombre,bufferMin);
}

@override
String toString() {
    return 'ModalidadItem(codigo: $codigo, nombre: $nombre, bufferMin: $bufferMin)';
}


}

/// @nodoc
abstract mixin class _$ModalidadItemCopyWith<$Res> implements $ModalidadItemCopyWith<$Res> {
  factory _$ModalidadItemCopyWith(_ModalidadItem value, $Res Function(_ModalidadItem) _then) = __$ModalidadItemCopyWithImpl;
@override @useResult
$Res call({
 String codigo, String nombre, int bufferMin
});




}
/// @nodoc
class __$ModalidadItemCopyWithImpl<$Res>
    implements _$ModalidadItemCopyWith<$Res> {
  __$ModalidadItemCopyWithImpl(this._self, this._then);

  final _ModalidadItem _self;
  final $Res Function(_ModalidadItem) _then;

/// Create a copy of ModalidadItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? codigo = null,Object? nombre = null,Object? bufferMin = null,}) {
  return _then(_ModalidadItem(
codigo: null == codigo ? _self.codigo : codigo // ignore: cast_nullable_to_non_nullable
as String,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,bufferMin: null == bufferMin ? _self.bufferMin : bufferMin // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ConsultorioItem {

 int get id; String get codigo; String get nombre;
/// Create a copy of ConsultorioItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConsultorioItemCopyWith<ConsultorioItem> get copyWith => _$ConsultorioItemCopyWithImpl<ConsultorioItem>(this as ConsultorioItem, _$identity);

  /// Serializes this ConsultorioItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ConsultorioItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConsultorioItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.codigo, _this.codigo) || other.codigo == _this.codigo)&&(identical(other.nombre, _this.nombre) || other.nombre == _this.nombre));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ConsultorioItem;
  return Object.hash(runtimeType,_this.id,_this.codigo,_this.nombre);
}

@override
String toString() {
  final _this = this as ConsultorioItem;
  return 'ConsultorioItem(id: ${_this.id}, codigo: ${_this.codigo}, nombre: ${_this.nombre})';
}


}

/// @nodoc
abstract mixin class $ConsultorioItemCopyWith<$Res>  {
  factory $ConsultorioItemCopyWith(ConsultorioItem value, $Res Function(ConsultorioItem) _then) = _$ConsultorioItemCopyWithImpl;
@useResult
$Res call({
 int id, String codigo, String nombre
});




}
/// @nodoc
class _$ConsultorioItemCopyWithImpl<$Res>
    implements $ConsultorioItemCopyWith<$Res> {
  _$ConsultorioItemCopyWithImpl(this._self, this._then);

  final ConsultorioItem _self;
  final $Res Function(ConsultorioItem) _then;

/// Create a copy of ConsultorioItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? codigo = null,Object? nombre = null,}) {
  return _then(ConsultorioItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,codigo: null == codigo ? _self.codigo : codigo // ignore: cast_nullable_to_non_nullable
as String,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ConsultorioItem].
extension ConsultorioItemPatterns on ConsultorioItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConsultorioItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConsultorioItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConsultorioItem value)  $default,){
final _that = this;
switch (_that) {
case _ConsultorioItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConsultorioItem value)?  $default,){
final _that = this;
switch (_that) {
case _ConsultorioItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String codigo,  String nombre)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConsultorioItem() when $default != null:
return $default(_that.id,_that.codigo,_that.nombre);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String codigo,  String nombre)  $default,) {final _that = this;
switch (_that) {
case _ConsultorioItem():
return $default(_that.id,_that.codigo,_that.nombre);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String codigo,  String nombre)?  $default,) {final _that = this;
switch (_that) {
case _ConsultorioItem() when $default != null:
return $default(_that.id,_that.codigo,_that.nombre);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConsultorioItem implements ConsultorioItem {
  const _ConsultorioItem({required this.id, required this.codigo, required this.nombre});
  factory _ConsultorioItem.fromJson(Map<String, dynamic> json) => _$ConsultorioItemFromJson(json);

@override final  int id;
@override final  String codigo;
@override final  String nombre;

/// Create a copy of ConsultorioItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConsultorioItemCopyWith<_ConsultorioItem> get copyWith => __$ConsultorioItemCopyWithImpl<_ConsultorioItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConsultorioItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConsultorioItem&&(identical(other.id, id) || other.id == id)&&(identical(other.codigo, codigo) || other.codigo == codigo)&&(identical(other.nombre, nombre) || other.nombre == nombre));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,codigo,nombre);
}

@override
String toString() {
    return 'ConsultorioItem(id: $id, codigo: $codigo, nombre: $nombre)';
}


}

/// @nodoc
abstract mixin class _$ConsultorioItemCopyWith<$Res> implements $ConsultorioItemCopyWith<$Res> {
  factory _$ConsultorioItemCopyWith(_ConsultorioItem value, $Res Function(_ConsultorioItem) _then) = __$ConsultorioItemCopyWithImpl;
@override @useResult
$Res call({
 int id, String codigo, String nombre
});




}
/// @nodoc
class __$ConsultorioItemCopyWithImpl<$Res>
    implements _$ConsultorioItemCopyWith<$Res> {
  __$ConsultorioItemCopyWithImpl(this._self, this._then);

  final _ConsultorioItem _self;
  final $Res Function(_ConsultorioItem) _then;

/// Create a copy of ConsultorioItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? codigo = null,Object? nombre = null,}) {
  return _then(_ConsultorioItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,codigo: null == codigo ? _self.codigo : codigo // ignore: cast_nullable_to_non_nullable
as String,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SimpleCatalogoItem {

 int get id; String get nombre;
/// Create a copy of SimpleCatalogoItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SimpleCatalogoItemCopyWith<SimpleCatalogoItem> get copyWith => _$SimpleCatalogoItemCopyWithImpl<SimpleCatalogoItem>(this as SimpleCatalogoItem, _$identity);

  /// Serializes this SimpleCatalogoItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SimpleCatalogoItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SimpleCatalogoItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nombre, _this.nombre) || other.nombre == _this.nombre));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SimpleCatalogoItem;
  return Object.hash(runtimeType,_this.id,_this.nombre);
}

@override
String toString() {
  final _this = this as SimpleCatalogoItem;
  return 'SimpleCatalogoItem(id: ${_this.id}, nombre: ${_this.nombre})';
}


}

/// @nodoc
abstract mixin class $SimpleCatalogoItemCopyWith<$Res>  {
  factory $SimpleCatalogoItemCopyWith(SimpleCatalogoItem value, $Res Function(SimpleCatalogoItem) _then) = _$SimpleCatalogoItemCopyWithImpl;
@useResult
$Res call({
 int id, String nombre
});




}
/// @nodoc
class _$SimpleCatalogoItemCopyWithImpl<$Res>
    implements $SimpleCatalogoItemCopyWith<$Res> {
  _$SimpleCatalogoItemCopyWithImpl(this._self, this._then);

  final SimpleCatalogoItem _self;
  final $Res Function(SimpleCatalogoItem) _then;

/// Create a copy of SimpleCatalogoItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nombre = null,}) {
  return _then(SimpleCatalogoItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SimpleCatalogoItem].
extension SimpleCatalogoItemPatterns on SimpleCatalogoItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SimpleCatalogoItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SimpleCatalogoItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SimpleCatalogoItem value)  $default,){
final _that = this;
switch (_that) {
case _SimpleCatalogoItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SimpleCatalogoItem value)?  $default,){
final _that = this;
switch (_that) {
case _SimpleCatalogoItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String nombre)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SimpleCatalogoItem() when $default != null:
return $default(_that.id,_that.nombre);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String nombre)  $default,) {final _that = this;
switch (_that) {
case _SimpleCatalogoItem():
return $default(_that.id,_that.nombre);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String nombre)?  $default,) {final _that = this;
switch (_that) {
case _SimpleCatalogoItem() when $default != null:
return $default(_that.id,_that.nombre);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SimpleCatalogoItem implements SimpleCatalogoItem {
  const _SimpleCatalogoItem({required this.id, required this.nombre});
  factory _SimpleCatalogoItem.fromJson(Map<String, dynamic> json) => _$SimpleCatalogoItemFromJson(json);

@override final  int id;
@override final  String nombre;

/// Create a copy of SimpleCatalogoItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SimpleCatalogoItemCopyWith<_SimpleCatalogoItem> get copyWith => __$SimpleCatalogoItemCopyWithImpl<_SimpleCatalogoItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SimpleCatalogoItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SimpleCatalogoItem&&(identical(other.id, id) || other.id == id)&&(identical(other.nombre, nombre) || other.nombre == nombre));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nombre);
}

@override
String toString() {
    return 'SimpleCatalogoItem(id: $id, nombre: $nombre)';
}


}

/// @nodoc
abstract mixin class _$SimpleCatalogoItemCopyWith<$Res> implements $SimpleCatalogoItemCopyWith<$Res> {
  factory _$SimpleCatalogoItemCopyWith(_SimpleCatalogoItem value, $Res Function(_SimpleCatalogoItem) _then) = __$SimpleCatalogoItemCopyWithImpl;
@override @useResult
$Res call({
 int id, String nombre
});




}
/// @nodoc
class __$SimpleCatalogoItemCopyWithImpl<$Res>
    implements _$SimpleCatalogoItemCopyWith<$Res> {
  __$SimpleCatalogoItemCopyWithImpl(this._self, this._then);

  final _SimpleCatalogoItem _self;
  final $Res Function(_SimpleCatalogoItem) _then;

/// Create a copy of SimpleCatalogoItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nombre = null,}) {
  return _then(_SimpleCatalogoItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$MetodoPagoItem {

 String get codigo; String get nombre; bool get enLinea;
/// Create a copy of MetodoPagoItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MetodoPagoItemCopyWith<MetodoPagoItem> get copyWith => _$MetodoPagoItemCopyWithImpl<MetodoPagoItem>(this as MetodoPagoItem, _$identity);

  /// Serializes this MetodoPagoItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MetodoPagoItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MetodoPagoItem&&(identical(other.codigo, _this.codigo) || other.codigo == _this.codigo)&&(identical(other.nombre, _this.nombre) || other.nombre == _this.nombre)&&(identical(other.enLinea, _this.enLinea) || other.enLinea == _this.enLinea));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MetodoPagoItem;
  return Object.hash(runtimeType,_this.codigo,_this.nombre,_this.enLinea);
}

@override
String toString() {
  final _this = this as MetodoPagoItem;
  return 'MetodoPagoItem(codigo: ${_this.codigo}, nombre: ${_this.nombre}, enLinea: ${_this.enLinea})';
}


}

/// @nodoc
abstract mixin class $MetodoPagoItemCopyWith<$Res>  {
  factory $MetodoPagoItemCopyWith(MetodoPagoItem value, $Res Function(MetodoPagoItem) _then) = _$MetodoPagoItemCopyWithImpl;
@useResult
$Res call({
 String codigo, String nombre, bool enLinea
});




}
/// @nodoc
class _$MetodoPagoItemCopyWithImpl<$Res>
    implements $MetodoPagoItemCopyWith<$Res> {
  _$MetodoPagoItemCopyWithImpl(this._self, this._then);

  final MetodoPagoItem _self;
  final $Res Function(MetodoPagoItem) _then;

/// Create a copy of MetodoPagoItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? codigo = null,Object? nombre = null,Object? enLinea = null,}) {
  return _then(MetodoPagoItem(
codigo: null == codigo ? _self.codigo : codigo // ignore: cast_nullable_to_non_nullable
as String,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,enLinea: null == enLinea ? _self.enLinea : enLinea // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MetodoPagoItem].
extension MetodoPagoItemPatterns on MetodoPagoItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MetodoPagoItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MetodoPagoItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MetodoPagoItem value)  $default,){
final _that = this;
switch (_that) {
case _MetodoPagoItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MetodoPagoItem value)?  $default,){
final _that = this;
switch (_that) {
case _MetodoPagoItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String codigo,  String nombre,  bool enLinea)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MetodoPagoItem() when $default != null:
return $default(_that.codigo,_that.nombre,_that.enLinea);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String codigo,  String nombre,  bool enLinea)  $default,) {final _that = this;
switch (_that) {
case _MetodoPagoItem():
return $default(_that.codigo,_that.nombre,_that.enLinea);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String codigo,  String nombre,  bool enLinea)?  $default,) {final _that = this;
switch (_that) {
case _MetodoPagoItem() when $default != null:
return $default(_that.codigo,_that.nombre,_that.enLinea);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MetodoPagoItem implements MetodoPagoItem {
  const _MetodoPagoItem({required this.codigo, required this.nombre, this.enLinea = false});
  factory _MetodoPagoItem.fromJson(Map<String, dynamic> json) => _$MetodoPagoItemFromJson(json);

@override final  String codigo;
@override final  String nombre;
@override@JsonKey() final  bool enLinea;

/// Create a copy of MetodoPagoItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MetodoPagoItemCopyWith<_MetodoPagoItem> get copyWith => __$MetodoPagoItemCopyWithImpl<_MetodoPagoItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MetodoPagoItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MetodoPagoItem&&(identical(other.codigo, codigo) || other.codigo == codigo)&&(identical(other.nombre, nombre) || other.nombre == nombre)&&(identical(other.enLinea, enLinea) || other.enLinea == enLinea));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,codigo,nombre,enLinea);
}

@override
String toString() {
    return 'MetodoPagoItem(codigo: $codigo, nombre: $nombre, enLinea: $enLinea)';
}


}

/// @nodoc
abstract mixin class _$MetodoPagoItemCopyWith<$Res> implements $MetodoPagoItemCopyWith<$Res> {
  factory _$MetodoPagoItemCopyWith(_MetodoPagoItem value, $Res Function(_MetodoPagoItem) _then) = __$MetodoPagoItemCopyWithImpl;
@override @useResult
$Res call({
 String codigo, String nombre, bool enLinea
});




}
/// @nodoc
class __$MetodoPagoItemCopyWithImpl<$Res>
    implements _$MetodoPagoItemCopyWith<$Res> {
  __$MetodoPagoItemCopyWithImpl(this._self, this._then);

  final _MetodoPagoItem _self;
  final $Res Function(_MetodoPagoItem) _then;

/// Create a copy of MetodoPagoItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? codigo = null,Object? nombre = null,Object? enLinea = null,}) {
  return _then(_MetodoPagoItem(
codigo: null == codigo ? _self.codigo : codigo // ignore: cast_nullable_to_non_nullable
as String,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,enLinea: null == enLinea ? _self.enLinea : enLinea // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$MotivoCancelacionItem {

 int get id; String get nombre; String get aplicaA;
/// Create a copy of MotivoCancelacionItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MotivoCancelacionItemCopyWith<MotivoCancelacionItem> get copyWith => _$MotivoCancelacionItemCopyWithImpl<MotivoCancelacionItem>(this as MotivoCancelacionItem, _$identity);

  /// Serializes this MotivoCancelacionItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MotivoCancelacionItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MotivoCancelacionItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nombre, _this.nombre) || other.nombre == _this.nombre)&&(identical(other.aplicaA, _this.aplicaA) || other.aplicaA == _this.aplicaA));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MotivoCancelacionItem;
  return Object.hash(runtimeType,_this.id,_this.nombre,_this.aplicaA);
}

@override
String toString() {
  final _this = this as MotivoCancelacionItem;
  return 'MotivoCancelacionItem(id: ${_this.id}, nombre: ${_this.nombre}, aplicaA: ${_this.aplicaA})';
}


}

/// @nodoc
abstract mixin class $MotivoCancelacionItemCopyWith<$Res>  {
  factory $MotivoCancelacionItemCopyWith(MotivoCancelacionItem value, $Res Function(MotivoCancelacionItem) _then) = _$MotivoCancelacionItemCopyWithImpl;
@useResult
$Res call({
 int id, String nombre, String aplicaA
});




}
/// @nodoc
class _$MotivoCancelacionItemCopyWithImpl<$Res>
    implements $MotivoCancelacionItemCopyWith<$Res> {
  _$MotivoCancelacionItemCopyWithImpl(this._self, this._then);

  final MotivoCancelacionItem _self;
  final $Res Function(MotivoCancelacionItem) _then;

/// Create a copy of MotivoCancelacionItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nombre = null,Object? aplicaA = null,}) {
  return _then(MotivoCancelacionItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,aplicaA: null == aplicaA ? _self.aplicaA : aplicaA // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MotivoCancelacionItem].
extension MotivoCancelacionItemPatterns on MotivoCancelacionItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MotivoCancelacionItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MotivoCancelacionItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MotivoCancelacionItem value)  $default,){
final _that = this;
switch (_that) {
case _MotivoCancelacionItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MotivoCancelacionItem value)?  $default,){
final _that = this;
switch (_that) {
case _MotivoCancelacionItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String nombre,  String aplicaA)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MotivoCancelacionItem() when $default != null:
return $default(_that.id,_that.nombre,_that.aplicaA);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String nombre,  String aplicaA)  $default,) {final _that = this;
switch (_that) {
case _MotivoCancelacionItem():
return $default(_that.id,_that.nombre,_that.aplicaA);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String nombre,  String aplicaA)?  $default,) {final _that = this;
switch (_that) {
case _MotivoCancelacionItem() when $default != null:
return $default(_that.id,_that.nombre,_that.aplicaA);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MotivoCancelacionItem implements MotivoCancelacionItem {
  const _MotivoCancelacionItem({required this.id, required this.nombre, required this.aplicaA});
  factory _MotivoCancelacionItem.fromJson(Map<String, dynamic> json) => _$MotivoCancelacionItemFromJson(json);

@override final  int id;
@override final  String nombre;
@override final  String aplicaA;

/// Create a copy of MotivoCancelacionItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MotivoCancelacionItemCopyWith<_MotivoCancelacionItem> get copyWith => __$MotivoCancelacionItemCopyWithImpl<_MotivoCancelacionItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MotivoCancelacionItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MotivoCancelacionItem&&(identical(other.id, id) || other.id == id)&&(identical(other.nombre, nombre) || other.nombre == nombre)&&(identical(other.aplicaA, aplicaA) || other.aplicaA == aplicaA));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nombre,aplicaA);
}

@override
String toString() {
    return 'MotivoCancelacionItem(id: $id, nombre: $nombre, aplicaA: $aplicaA)';
}


}

/// @nodoc
abstract mixin class _$MotivoCancelacionItemCopyWith<$Res> implements $MotivoCancelacionItemCopyWith<$Res> {
  factory _$MotivoCancelacionItemCopyWith(_MotivoCancelacionItem value, $Res Function(_MotivoCancelacionItem) _then) = __$MotivoCancelacionItemCopyWithImpl;
@override @useResult
$Res call({
 int id, String nombre, String aplicaA
});




}
/// @nodoc
class __$MotivoCancelacionItemCopyWithImpl<$Res>
    implements _$MotivoCancelacionItemCopyWith<$Res> {
  __$MotivoCancelacionItemCopyWithImpl(this._self, this._then);

  final _MotivoCancelacionItem _self;
  final $Res Function(_MotivoCancelacionItem) _then;

/// Create a copy of MotivoCancelacionItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nombre = null,Object? aplicaA = null,}) {
  return _then(_MotivoCancelacionItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,aplicaA: null == aplicaA ? _self.aplicaA : aplicaA // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$FeriadoItem {

 String get fecha; String get nombre; bool get cierraClinica;
/// Create a copy of FeriadoItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeriadoItemCopyWith<FeriadoItem> get copyWith => _$FeriadoItemCopyWithImpl<FeriadoItem>(this as FeriadoItem, _$identity);

  /// Serializes this FeriadoItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FeriadoItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeriadoItem&&(identical(other.fecha, _this.fecha) || other.fecha == _this.fecha)&&(identical(other.nombre, _this.nombre) || other.nombre == _this.nombre)&&(identical(other.cierraClinica, _this.cierraClinica) || other.cierraClinica == _this.cierraClinica));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FeriadoItem;
  return Object.hash(runtimeType,_this.fecha,_this.nombre,_this.cierraClinica);
}

@override
String toString() {
  final _this = this as FeriadoItem;
  return 'FeriadoItem(fecha: ${_this.fecha}, nombre: ${_this.nombre}, cierraClinica: ${_this.cierraClinica})';
}


}

/// @nodoc
abstract mixin class $FeriadoItemCopyWith<$Res>  {
  factory $FeriadoItemCopyWith(FeriadoItem value, $Res Function(FeriadoItem) _then) = _$FeriadoItemCopyWithImpl;
@useResult
$Res call({
 String fecha, String nombre, bool cierraClinica
});




}
/// @nodoc
class _$FeriadoItemCopyWithImpl<$Res>
    implements $FeriadoItemCopyWith<$Res> {
  _$FeriadoItemCopyWithImpl(this._self, this._then);

  final FeriadoItem _self;
  final $Res Function(FeriadoItem) _then;

/// Create a copy of FeriadoItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fecha = null,Object? nombre = null,Object? cierraClinica = null,}) {
  return _then(FeriadoItem(
fecha: null == fecha ? _self.fecha : fecha // ignore: cast_nullable_to_non_nullable
as String,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,cierraClinica: null == cierraClinica ? _self.cierraClinica : cierraClinica // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FeriadoItem].
extension FeriadoItemPatterns on FeriadoItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeriadoItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeriadoItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeriadoItem value)  $default,){
final _that = this;
switch (_that) {
case _FeriadoItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeriadoItem value)?  $default,){
final _that = this;
switch (_that) {
case _FeriadoItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String fecha,  String nombre,  bool cierraClinica)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeriadoItem() when $default != null:
return $default(_that.fecha,_that.nombre,_that.cierraClinica);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String fecha,  String nombre,  bool cierraClinica)  $default,) {final _that = this;
switch (_that) {
case _FeriadoItem():
return $default(_that.fecha,_that.nombre,_that.cierraClinica);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String fecha,  String nombre,  bool cierraClinica)?  $default,) {final _that = this;
switch (_that) {
case _FeriadoItem() when $default != null:
return $default(_that.fecha,_that.nombre,_that.cierraClinica);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FeriadoItem implements FeriadoItem {
  const _FeriadoItem({required this.fecha, required this.nombre, this.cierraClinica = true});
  factory _FeriadoItem.fromJson(Map<String, dynamic> json) => _$FeriadoItemFromJson(json);

@override final  String fecha;
@override final  String nombre;
@override@JsonKey() final  bool cierraClinica;

/// Create a copy of FeriadoItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeriadoItemCopyWith<_FeriadoItem> get copyWith => __$FeriadoItemCopyWithImpl<_FeriadoItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FeriadoItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeriadoItem&&(identical(other.fecha, fecha) || other.fecha == fecha)&&(identical(other.nombre, nombre) || other.nombre == nombre)&&(identical(other.cierraClinica, cierraClinica) || other.cierraClinica == cierraClinica));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,fecha,nombre,cierraClinica);
}

@override
String toString() {
    return 'FeriadoItem(fecha: $fecha, nombre: $nombre, cierraClinica: $cierraClinica)';
}


}

/// @nodoc
abstract mixin class _$FeriadoItemCopyWith<$Res> implements $FeriadoItemCopyWith<$Res> {
  factory _$FeriadoItemCopyWith(_FeriadoItem value, $Res Function(_FeriadoItem) _then) = __$FeriadoItemCopyWithImpl;
@override @useResult
$Res call({
 String fecha, String nombre, bool cierraClinica
});




}
/// @nodoc
class __$FeriadoItemCopyWithImpl<$Res>
    implements _$FeriadoItemCopyWith<$Res> {
  __$FeriadoItemCopyWithImpl(this._self, this._then);

  final _FeriadoItem _self;
  final $Res Function(_FeriadoItem) _then;

/// Create a copy of FeriadoItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fecha = null,Object? nombre = null,Object? cierraClinica = null,}) {
  return _then(_FeriadoItem(
fecha: null == fecha ? _self.fecha : fecha // ignore: cast_nullable_to_non_nullable
as String,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,cierraClinica: null == cierraClinica ? _self.cierraClinica : cierraClinica // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CatalogosData {

 List<ServicioItem> get servicios; List<ModalidadItem> get modalidades; List<ConsultorioItem> get consultorios; List<SimpleCatalogoItem> get especialidades; List<SimpleCatalogoItem> get tecnicas; List<MetodoPagoItem> get metodosPago; List<MotivoCancelacionItem> get motivosCancelacion; List<SimpleCatalogoItem> get tiposAusencia;
/// Create a copy of CatalogosData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogosDataCopyWith<CatalogosData> get copyWith => _$CatalogosDataCopyWithImpl<CatalogosData>(this as CatalogosData, _$identity);

  /// Serializes this CatalogosData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogosData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogosData&&const DeepCollectionEquality().equals(other.servicios, _this.servicios)&&const DeepCollectionEquality().equals(other.modalidades, _this.modalidades)&&const DeepCollectionEquality().equals(other.consultorios, _this.consultorios)&&const DeepCollectionEquality().equals(other.especialidades, _this.especialidades)&&const DeepCollectionEquality().equals(other.tecnicas, _this.tecnicas)&&const DeepCollectionEquality().equals(other.metodosPago, _this.metodosPago)&&const DeepCollectionEquality().equals(other.motivosCancelacion, _this.motivosCancelacion)&&const DeepCollectionEquality().equals(other.tiposAusencia, _this.tiposAusencia));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogosData;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.servicios),const DeepCollectionEquality().hash(_this.modalidades),const DeepCollectionEquality().hash(_this.consultorios),const DeepCollectionEquality().hash(_this.especialidades),const DeepCollectionEquality().hash(_this.tecnicas),const DeepCollectionEquality().hash(_this.metodosPago),const DeepCollectionEquality().hash(_this.motivosCancelacion),const DeepCollectionEquality().hash(_this.tiposAusencia));
}

@override
String toString() {
  final _this = this as CatalogosData;
  return 'CatalogosData(servicios: ${_this.servicios}, modalidades: ${_this.modalidades}, consultorios: ${_this.consultorios}, especialidades: ${_this.especialidades}, tecnicas: ${_this.tecnicas}, metodosPago: ${_this.metodosPago}, motivosCancelacion: ${_this.motivosCancelacion}, tiposAusencia: ${_this.tiposAusencia})';
}


}

/// @nodoc
abstract mixin class $CatalogosDataCopyWith<$Res>  {
  factory $CatalogosDataCopyWith(CatalogosData value, $Res Function(CatalogosData) _then) = _$CatalogosDataCopyWithImpl;
@useResult
$Res call({
 List<ServicioItem> servicios, List<ModalidadItem> modalidades, List<ConsultorioItem> consultorios, List<SimpleCatalogoItem> especialidades, List<SimpleCatalogoItem> tecnicas, List<MetodoPagoItem> metodosPago, List<MotivoCancelacionItem> motivosCancelacion, List<SimpleCatalogoItem> tiposAusencia
});




}
/// @nodoc
class _$CatalogosDataCopyWithImpl<$Res>
    implements $CatalogosDataCopyWith<$Res> {
  _$CatalogosDataCopyWithImpl(this._self, this._then);

  final CatalogosData _self;
  final $Res Function(CatalogosData) _then;

/// Create a copy of CatalogosData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? servicios = null,Object? modalidades = null,Object? consultorios = null,Object? especialidades = null,Object? tecnicas = null,Object? metodosPago = null,Object? motivosCancelacion = null,Object? tiposAusencia = null,}) {
  return _then(CatalogosData(
servicios: null == servicios ? _self.servicios : servicios // ignore: cast_nullable_to_non_nullable
as List<ServicioItem>,modalidades: null == modalidades ? _self.modalidades : modalidades // ignore: cast_nullable_to_non_nullable
as List<ModalidadItem>,consultorios: null == consultorios ? _self.consultorios : consultorios // ignore: cast_nullable_to_non_nullable
as List<ConsultorioItem>,especialidades: null == especialidades ? _self.especialidades : especialidades // ignore: cast_nullable_to_non_nullable
as List<SimpleCatalogoItem>,tecnicas: null == tecnicas ? _self.tecnicas : tecnicas // ignore: cast_nullable_to_non_nullable
as List<SimpleCatalogoItem>,metodosPago: null == metodosPago ? _self.metodosPago : metodosPago // ignore: cast_nullable_to_non_nullable
as List<MetodoPagoItem>,motivosCancelacion: null == motivosCancelacion ? _self.motivosCancelacion : motivosCancelacion // ignore: cast_nullable_to_non_nullable
as List<MotivoCancelacionItem>,tiposAusencia: null == tiposAusencia ? _self.tiposAusencia : tiposAusencia // ignore: cast_nullable_to_non_nullable
as List<SimpleCatalogoItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogosData].
extension CatalogosDataPatterns on CatalogosData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogosData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogosData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogosData value)  $default,){
final _that = this;
switch (_that) {
case _CatalogosData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogosData value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogosData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ServicioItem> servicios,  List<ModalidadItem> modalidades,  List<ConsultorioItem> consultorios,  List<SimpleCatalogoItem> especialidades,  List<SimpleCatalogoItem> tecnicas,  List<MetodoPagoItem> metodosPago,  List<MotivoCancelacionItem> motivosCancelacion,  List<SimpleCatalogoItem> tiposAusencia)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogosData() when $default != null:
return $default(_that.servicios,_that.modalidades,_that.consultorios,_that.especialidades,_that.tecnicas,_that.metodosPago,_that.motivosCancelacion,_that.tiposAusencia);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ServicioItem> servicios,  List<ModalidadItem> modalidades,  List<ConsultorioItem> consultorios,  List<SimpleCatalogoItem> especialidades,  List<SimpleCatalogoItem> tecnicas,  List<MetodoPagoItem> metodosPago,  List<MotivoCancelacionItem> motivosCancelacion,  List<SimpleCatalogoItem> tiposAusencia)  $default,) {final _that = this;
switch (_that) {
case _CatalogosData():
return $default(_that.servicios,_that.modalidades,_that.consultorios,_that.especialidades,_that.tecnicas,_that.metodosPago,_that.motivosCancelacion,_that.tiposAusencia);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ServicioItem> servicios,  List<ModalidadItem> modalidades,  List<ConsultorioItem> consultorios,  List<SimpleCatalogoItem> especialidades,  List<SimpleCatalogoItem> tecnicas,  List<MetodoPagoItem> metodosPago,  List<MotivoCancelacionItem> motivosCancelacion,  List<SimpleCatalogoItem> tiposAusencia)?  $default,) {final _that = this;
switch (_that) {
case _CatalogosData() when $default != null:
return $default(_that.servicios,_that.modalidades,_that.consultorios,_that.especialidades,_that.tecnicas,_that.metodosPago,_that.motivosCancelacion,_that.tiposAusencia);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogosData implements CatalogosData {
  const _CatalogosData({ List<ServicioItem> servicios = const <ServicioItem>[],  List<ModalidadItem> modalidades = const <ModalidadItem>[],  List<ConsultorioItem> consultorios = const <ConsultorioItem>[],  List<SimpleCatalogoItem> especialidades = const <SimpleCatalogoItem>[],  List<SimpleCatalogoItem> tecnicas = const <SimpleCatalogoItem>[],  List<MetodoPagoItem> metodosPago = const <MetodoPagoItem>[],  List<MotivoCancelacionItem> motivosCancelacion = const <MotivoCancelacionItem>[],  List<SimpleCatalogoItem> tiposAusencia = const <SimpleCatalogoItem>[]}): _servicios = servicios,_modalidades = modalidades,_consultorios = consultorios,_especialidades = especialidades,_tecnicas = tecnicas,_metodosPago = metodosPago,_motivosCancelacion = motivosCancelacion,_tiposAusencia = tiposAusencia;
  factory _CatalogosData.fromJson(Map<String, dynamic> json) => _$CatalogosDataFromJson(json);

 final  List<ServicioItem> _servicios;
@override@JsonKey() List<ServicioItem> get servicios {
  if (_servicios is EqualUnmodifiableListView) return _servicios;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_servicios);
}

 final  List<ModalidadItem> _modalidades;
@override@JsonKey() List<ModalidadItem> get modalidades {
  if (_modalidades is EqualUnmodifiableListView) return _modalidades;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_modalidades);
}

 final  List<ConsultorioItem> _consultorios;
@override@JsonKey() List<ConsultorioItem> get consultorios {
  if (_consultorios is EqualUnmodifiableListView) return _consultorios;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_consultorios);
}

 final  List<SimpleCatalogoItem> _especialidades;
@override@JsonKey() List<SimpleCatalogoItem> get especialidades {
  if (_especialidades is EqualUnmodifiableListView) return _especialidades;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_especialidades);
}

 final  List<SimpleCatalogoItem> _tecnicas;
@override@JsonKey() List<SimpleCatalogoItem> get tecnicas {
  if (_tecnicas is EqualUnmodifiableListView) return _tecnicas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tecnicas);
}

 final  List<MetodoPagoItem> _metodosPago;
@override@JsonKey() List<MetodoPagoItem> get metodosPago {
  if (_metodosPago is EqualUnmodifiableListView) return _metodosPago;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_metodosPago);
}

 final  List<MotivoCancelacionItem> _motivosCancelacion;
@override@JsonKey() List<MotivoCancelacionItem> get motivosCancelacion {
  if (_motivosCancelacion is EqualUnmodifiableListView) return _motivosCancelacion;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_motivosCancelacion);
}

 final  List<SimpleCatalogoItem> _tiposAusencia;
@override@JsonKey() List<SimpleCatalogoItem> get tiposAusencia {
  if (_tiposAusencia is EqualUnmodifiableListView) return _tiposAusencia;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tiposAusencia);
}


/// Create a copy of CatalogosData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogosDataCopyWith<_CatalogosData> get copyWith => __$CatalogosDataCopyWithImpl<_CatalogosData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogosDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogosData&&const DeepCollectionEquality().equals(other.servicios, _servicios)&&const DeepCollectionEquality().equals(other.modalidades, _modalidades)&&const DeepCollectionEquality().equals(other.consultorios, _consultorios)&&const DeepCollectionEquality().equals(other.especialidades, _especialidades)&&const DeepCollectionEquality().equals(other.tecnicas, _tecnicas)&&const DeepCollectionEquality().equals(other.metodosPago, _metodosPago)&&const DeepCollectionEquality().equals(other.motivosCancelacion, _motivosCancelacion)&&const DeepCollectionEquality().equals(other.tiposAusencia, _tiposAusencia));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_servicios),const DeepCollectionEquality().hash(_modalidades),const DeepCollectionEquality().hash(_consultorios),const DeepCollectionEquality().hash(_especialidades),const DeepCollectionEquality().hash(_tecnicas),const DeepCollectionEquality().hash(_metodosPago),const DeepCollectionEquality().hash(_motivosCancelacion),const DeepCollectionEquality().hash(_tiposAusencia));
}

@override
String toString() {
    return 'CatalogosData(servicios: $servicios, modalidades: $modalidades, consultorios: $consultorios, especialidades: $especialidades, tecnicas: $tecnicas, metodosPago: $metodosPago, motivosCancelacion: $motivosCancelacion, tiposAusencia: $tiposAusencia)';
}


}

/// @nodoc
abstract mixin class _$CatalogosDataCopyWith<$Res> implements $CatalogosDataCopyWith<$Res> {
  factory _$CatalogosDataCopyWith(_CatalogosData value, $Res Function(_CatalogosData) _then) = __$CatalogosDataCopyWithImpl;
@override @useResult
$Res call({
 List<ServicioItem> servicios, List<ModalidadItem> modalidades, List<ConsultorioItem> consultorios, List<SimpleCatalogoItem> especialidades, List<SimpleCatalogoItem> tecnicas, List<MetodoPagoItem> metodosPago, List<MotivoCancelacionItem> motivosCancelacion, List<SimpleCatalogoItem> tiposAusencia
});




}
/// @nodoc
class __$CatalogosDataCopyWithImpl<$Res>
    implements _$CatalogosDataCopyWith<$Res> {
  __$CatalogosDataCopyWithImpl(this._self, this._then);

  final _CatalogosData _self;
  final $Res Function(_CatalogosData) _then;

/// Create a copy of CatalogosData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? servicios = null,Object? modalidades = null,Object? consultorios = null,Object? especialidades = null,Object? tecnicas = null,Object? metodosPago = null,Object? motivosCancelacion = null,Object? tiposAusencia = null,}) {
  return _then(_CatalogosData(
servicios: null == servicios ? _self._servicios : servicios // ignore: cast_nullable_to_non_nullable
as List<ServicioItem>,modalidades: null == modalidades ? _self._modalidades : modalidades // ignore: cast_nullable_to_non_nullable
as List<ModalidadItem>,consultorios: null == consultorios ? _self._consultorios : consultorios // ignore: cast_nullable_to_non_nullable
as List<ConsultorioItem>,especialidades: null == especialidades ? _self._especialidades : especialidades // ignore: cast_nullable_to_non_nullable
as List<SimpleCatalogoItem>,tecnicas: null == tecnicas ? _self._tecnicas : tecnicas // ignore: cast_nullable_to_non_nullable
as List<SimpleCatalogoItem>,metodosPago: null == metodosPago ? _self._metodosPago : metodosPago // ignore: cast_nullable_to_non_nullable
as List<MetodoPagoItem>,motivosCancelacion: null == motivosCancelacion ? _self._motivosCancelacion : motivosCancelacion // ignore: cast_nullable_to_non_nullable
as List<MotivoCancelacionItem>,tiposAusencia: null == tiposAusencia ? _self._tiposAusencia : tiposAusencia // ignore: cast_nullable_to_non_nullable
as List<SimpleCatalogoItem>,
  ));
}


}

// dart format on
