// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calendario_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CalendarioData {

 String get zonaHoraria; List<FisioterapeutaItem> get fisioterapeutas; List<CalendarioDia> get dias; List<Cita> get citas;
/// Create a copy of CalendarioData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarioDataCopyWith<CalendarioData> get copyWith => _$CalendarioDataCopyWithImpl<CalendarioData>(this as CalendarioData, _$identity);

  /// Serializes this CalendarioData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CalendarioData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarioData&&(identical(other.zonaHoraria, _this.zonaHoraria) || other.zonaHoraria == _this.zonaHoraria)&&const DeepCollectionEquality().equals(other.fisioterapeutas, _this.fisioterapeutas)&&const DeepCollectionEquality().equals(other.dias, _this.dias)&&const DeepCollectionEquality().equals(other.citas, _this.citas));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CalendarioData;
  return Object.hash(runtimeType,_this.zonaHoraria,const DeepCollectionEquality().hash(_this.fisioterapeutas),const DeepCollectionEquality().hash(_this.dias),const DeepCollectionEquality().hash(_this.citas));
}

@override
String toString() {
  final _this = this as CalendarioData;
  return 'CalendarioData(zonaHoraria: ${_this.zonaHoraria}, fisioterapeutas: ${_this.fisioterapeutas}, dias: ${_this.dias}, citas: ${_this.citas})';
}


}

/// @nodoc
abstract mixin class $CalendarioDataCopyWith<$Res>  {
  factory $CalendarioDataCopyWith(CalendarioData value, $Res Function(CalendarioData) _then) = _$CalendarioDataCopyWithImpl;
@useResult
$Res call({
 String zonaHoraria, List<FisioterapeutaItem> fisioterapeutas, List<CalendarioDia> dias, List<Cita> citas
});




}
/// @nodoc
class _$CalendarioDataCopyWithImpl<$Res>
    implements $CalendarioDataCopyWith<$Res> {
  _$CalendarioDataCopyWithImpl(this._self, this._then);

  final CalendarioData _self;
  final $Res Function(CalendarioData) _then;

/// Create a copy of CalendarioData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? zonaHoraria = null,Object? fisioterapeutas = null,Object? dias = null,Object? citas = null,}) {
  return _then(CalendarioData(
zonaHoraria: null == zonaHoraria ? _self.zonaHoraria : zonaHoraria // ignore: cast_nullable_to_non_nullable
as String,fisioterapeutas: null == fisioterapeutas ? _self.fisioterapeutas : fisioterapeutas // ignore: cast_nullable_to_non_nullable
as List<FisioterapeutaItem>,dias: null == dias ? _self.dias : dias // ignore: cast_nullable_to_non_nullable
as List<CalendarioDia>,citas: null == citas ? _self.citas : citas // ignore: cast_nullable_to_non_nullable
as List<Cita>,
  ));
}

}


/// Adds pattern-matching-related methods to [CalendarioData].
extension CalendarioDataPatterns on CalendarioData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarioData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarioData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarioData value)  $default,){
final _that = this;
switch (_that) {
case _CalendarioData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarioData value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarioData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String zonaHoraria,  List<FisioterapeutaItem> fisioterapeutas,  List<CalendarioDia> dias,  List<Cita> citas)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarioData() when $default != null:
return $default(_that.zonaHoraria,_that.fisioterapeutas,_that.dias,_that.citas);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String zonaHoraria,  List<FisioterapeutaItem> fisioterapeutas,  List<CalendarioDia> dias,  List<Cita> citas)  $default,) {final _that = this;
switch (_that) {
case _CalendarioData():
return $default(_that.zonaHoraria,_that.fisioterapeutas,_that.dias,_that.citas);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String zonaHoraria,  List<FisioterapeutaItem> fisioterapeutas,  List<CalendarioDia> dias,  List<Cita> citas)?  $default,) {final _that = this;
switch (_that) {
case _CalendarioData() when $default != null:
return $default(_that.zonaHoraria,_that.fisioterapeutas,_that.dias,_that.citas);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CalendarioData implements CalendarioData {
  const _CalendarioData({required this.zonaHoraria,  List<FisioterapeutaItem> fisioterapeutas = const <FisioterapeutaItem>[],  List<CalendarioDia> dias = const <CalendarioDia>[],  List<Cita> citas = const <Cita>[]}): _fisioterapeutas = fisioterapeutas,_dias = dias,_citas = citas;
  factory _CalendarioData.fromJson(Map<String, dynamic> json) => _$CalendarioDataFromJson(json);

@override final  String zonaHoraria;
 final  List<FisioterapeutaItem> _fisioterapeutas;
@override@JsonKey() List<FisioterapeutaItem> get fisioterapeutas {
  if (_fisioterapeutas is EqualUnmodifiableListView) return _fisioterapeutas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fisioterapeutas);
}

 final  List<CalendarioDia> _dias;
@override@JsonKey() List<CalendarioDia> get dias {
  if (_dias is EqualUnmodifiableListView) return _dias;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_dias);
}

 final  List<Cita> _citas;
@override@JsonKey() List<Cita> get citas {
  if (_citas is EqualUnmodifiableListView) return _citas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_citas);
}


/// Create a copy of CalendarioData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarioDataCopyWith<_CalendarioData> get copyWith => __$CalendarioDataCopyWithImpl<_CalendarioData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CalendarioDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarioData&&(identical(other.zonaHoraria, zonaHoraria) || other.zonaHoraria == zonaHoraria)&&const DeepCollectionEquality().equals(other.fisioterapeutas, _fisioterapeutas)&&const DeepCollectionEquality().equals(other.dias, _dias)&&const DeepCollectionEquality().equals(other.citas, _citas));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,zonaHoraria,const DeepCollectionEquality().hash(_fisioterapeutas),const DeepCollectionEquality().hash(_dias),const DeepCollectionEquality().hash(_citas));
}

@override
String toString() {
    return 'CalendarioData(zonaHoraria: $zonaHoraria, fisioterapeutas: $fisioterapeutas, dias: $dias, citas: $citas)';
}


}

/// @nodoc
abstract mixin class _$CalendarioDataCopyWith<$Res> implements $CalendarioDataCopyWith<$Res> {
  factory _$CalendarioDataCopyWith(_CalendarioData value, $Res Function(_CalendarioData) _then) = __$CalendarioDataCopyWithImpl;
@override @useResult
$Res call({
 String zonaHoraria, List<FisioterapeutaItem> fisioterapeutas, List<CalendarioDia> dias, List<Cita> citas
});




}
/// @nodoc
class __$CalendarioDataCopyWithImpl<$Res>
    implements _$CalendarioDataCopyWith<$Res> {
  __$CalendarioDataCopyWithImpl(this._self, this._then);

  final _CalendarioData _self;
  final $Res Function(_CalendarioData) _then;

/// Create a copy of CalendarioData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? zonaHoraria = null,Object? fisioterapeutas = null,Object? dias = null,Object? citas = null,}) {
  return _then(_CalendarioData(
zonaHoraria: null == zonaHoraria ? _self.zonaHoraria : zonaHoraria // ignore: cast_nullable_to_non_nullable
as String,fisioterapeutas: null == fisioterapeutas ? _self._fisioterapeutas : fisioterapeutas // ignore: cast_nullable_to_non_nullable
as List<FisioterapeutaItem>,dias: null == dias ? _self._dias : dias // ignore: cast_nullable_to_non_nullable
as List<CalendarioDia>,citas: null == citas ? _self._citas : citas // ignore: cast_nullable_to_non_nullable
as List<Cita>,
  ));
}


}


/// @nodoc
mixin _$CalendarioDia {

 String get fecha; CalendarioFeriado? get feriado; List<CalendarioDiaFisio> get fisioterapeutas;
/// Create a copy of CalendarioDia
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarioDiaCopyWith<CalendarioDia> get copyWith => _$CalendarioDiaCopyWithImpl<CalendarioDia>(this as CalendarioDia, _$identity);

  /// Serializes this CalendarioDia to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CalendarioDia;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarioDia&&(identical(other.fecha, _this.fecha) || other.fecha == _this.fecha)&&(identical(other.feriado, _this.feriado) || other.feriado == _this.feriado)&&const DeepCollectionEquality().equals(other.fisioterapeutas, _this.fisioterapeutas));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CalendarioDia;
  return Object.hash(runtimeType,_this.fecha,_this.feriado,const DeepCollectionEquality().hash(_this.fisioterapeutas));
}

@override
String toString() {
  final _this = this as CalendarioDia;
  return 'CalendarioDia(fecha: ${_this.fecha}, feriado: ${_this.feriado}, fisioterapeutas: ${_this.fisioterapeutas})';
}


}

/// @nodoc
abstract mixin class $CalendarioDiaCopyWith<$Res>  {
  factory $CalendarioDiaCopyWith(CalendarioDia value, $Res Function(CalendarioDia) _then) = _$CalendarioDiaCopyWithImpl;
@useResult
$Res call({
 String fecha, CalendarioFeriado? feriado, List<CalendarioDiaFisio> fisioterapeutas
});


$CalendarioFeriadoCopyWith<$Res>? get feriado;

}
/// @nodoc
class _$CalendarioDiaCopyWithImpl<$Res>
    implements $CalendarioDiaCopyWith<$Res> {
  _$CalendarioDiaCopyWithImpl(this._self, this._then);

  final CalendarioDia _self;
  final $Res Function(CalendarioDia) _then;

/// Create a copy of CalendarioDia
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fecha = null,Object? feriado = freezed,Object? fisioterapeutas = null,}) {
  return _then(CalendarioDia(
fecha: null == fecha ? _self.fecha : fecha // ignore: cast_nullable_to_non_nullable
as String,feriado: freezed == feriado ? _self.feriado : feriado // ignore: cast_nullable_to_non_nullable
as CalendarioFeriado?,fisioterapeutas: null == fisioterapeutas ? _self.fisioterapeutas : fisioterapeutas // ignore: cast_nullable_to_non_nullable
as List<CalendarioDiaFisio>,
  ));
}
/// Create a copy of CalendarioDia
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CalendarioFeriadoCopyWith<$Res>? get feriado {
    if (_self.feriado == null) {
    return null;
  }

  return $CalendarioFeriadoCopyWith<$Res>(_self.feriado!, (value) {
    return _then(_self.copyWith(feriado: value));
  });
}
}


/// Adds pattern-matching-related methods to [CalendarioDia].
extension CalendarioDiaPatterns on CalendarioDia {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarioDia value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarioDia() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarioDia value)  $default,){
final _that = this;
switch (_that) {
case _CalendarioDia():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarioDia value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarioDia() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String fecha,  CalendarioFeriado? feriado,  List<CalendarioDiaFisio> fisioterapeutas)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarioDia() when $default != null:
return $default(_that.fecha,_that.feriado,_that.fisioterapeutas);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String fecha,  CalendarioFeriado? feriado,  List<CalendarioDiaFisio> fisioterapeutas)  $default,) {final _that = this;
switch (_that) {
case _CalendarioDia():
return $default(_that.fecha,_that.feriado,_that.fisioterapeutas);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String fecha,  CalendarioFeriado? feriado,  List<CalendarioDiaFisio> fisioterapeutas)?  $default,) {final _that = this;
switch (_that) {
case _CalendarioDia() when $default != null:
return $default(_that.fecha,_that.feriado,_that.fisioterapeutas);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CalendarioDia implements CalendarioDia {
  const _CalendarioDia({required this.fecha, this.feriado,  List<CalendarioDiaFisio> fisioterapeutas = const <CalendarioDiaFisio>[]}): _fisioterapeutas = fisioterapeutas;
  factory _CalendarioDia.fromJson(Map<String, dynamic> json) => _$CalendarioDiaFromJson(json);

@override final  String fecha;
@override final  CalendarioFeriado? feriado;
 final  List<CalendarioDiaFisio> _fisioterapeutas;
@override@JsonKey() List<CalendarioDiaFisio> get fisioterapeutas {
  if (_fisioterapeutas is EqualUnmodifiableListView) return _fisioterapeutas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fisioterapeutas);
}


/// Create a copy of CalendarioDia
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarioDiaCopyWith<_CalendarioDia> get copyWith => __$CalendarioDiaCopyWithImpl<_CalendarioDia>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CalendarioDiaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarioDia&&(identical(other.fecha, fecha) || other.fecha == fecha)&&(identical(other.feriado, feriado) || other.feriado == feriado)&&const DeepCollectionEquality().equals(other.fisioterapeutas, _fisioterapeutas));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,fecha,feriado,const DeepCollectionEquality().hash(_fisioterapeutas));
}

@override
String toString() {
    return 'CalendarioDia(fecha: $fecha, feriado: $feriado, fisioterapeutas: $fisioterapeutas)';
}


}

/// @nodoc
abstract mixin class _$CalendarioDiaCopyWith<$Res> implements $CalendarioDiaCopyWith<$Res> {
  factory _$CalendarioDiaCopyWith(_CalendarioDia value, $Res Function(_CalendarioDia) _then) = __$CalendarioDiaCopyWithImpl;
@override @useResult
$Res call({
 String fecha, CalendarioFeriado? feriado, List<CalendarioDiaFisio> fisioterapeutas
});


@override $CalendarioFeriadoCopyWith<$Res>? get feriado;

}
/// @nodoc
class __$CalendarioDiaCopyWithImpl<$Res>
    implements _$CalendarioDiaCopyWith<$Res> {
  __$CalendarioDiaCopyWithImpl(this._self, this._then);

  final _CalendarioDia _self;
  final $Res Function(_CalendarioDia) _then;

/// Create a copy of CalendarioDia
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fecha = null,Object? feriado = freezed,Object? fisioterapeutas = null,}) {
  return _then(_CalendarioDia(
fecha: null == fecha ? _self.fecha : fecha // ignore: cast_nullable_to_non_nullable
as String,feriado: freezed == feriado ? _self.feriado : feriado // ignore: cast_nullable_to_non_nullable
as CalendarioFeriado?,fisioterapeutas: null == fisioterapeutas ? _self._fisioterapeutas : fisioterapeutas // ignore: cast_nullable_to_non_nullable
as List<CalendarioDiaFisio>,
  ));
}

/// Create a copy of CalendarioDia
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CalendarioFeriadoCopyWith<$Res>? get feriado {
    if (_self.feriado == null) {
    return null;
  }

  return $CalendarioFeriadoCopyWith<$Res>(_self.feriado!, (value) {
    return _then(_self.copyWith(feriado: value));
  });
}
}


/// @nodoc
mixin _$CalendarioFeriado {

 String get nombre; bool get cierraClinica;
/// Create a copy of CalendarioFeriado
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarioFeriadoCopyWith<CalendarioFeriado> get copyWith => _$CalendarioFeriadoCopyWithImpl<CalendarioFeriado>(this as CalendarioFeriado, _$identity);

  /// Serializes this CalendarioFeriado to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CalendarioFeriado;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarioFeriado&&(identical(other.nombre, _this.nombre) || other.nombre == _this.nombre)&&(identical(other.cierraClinica, _this.cierraClinica) || other.cierraClinica == _this.cierraClinica));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CalendarioFeriado;
  return Object.hash(runtimeType,_this.nombre,_this.cierraClinica);
}

@override
String toString() {
  final _this = this as CalendarioFeriado;
  return 'CalendarioFeriado(nombre: ${_this.nombre}, cierraClinica: ${_this.cierraClinica})';
}


}

/// @nodoc
abstract mixin class $CalendarioFeriadoCopyWith<$Res>  {
  factory $CalendarioFeriadoCopyWith(CalendarioFeriado value, $Res Function(CalendarioFeriado) _then) = _$CalendarioFeriadoCopyWithImpl;
@useResult
$Res call({
 String nombre, bool cierraClinica
});




}
/// @nodoc
class _$CalendarioFeriadoCopyWithImpl<$Res>
    implements $CalendarioFeriadoCopyWith<$Res> {
  _$CalendarioFeriadoCopyWithImpl(this._self, this._then);

  final CalendarioFeriado _self;
  final $Res Function(CalendarioFeriado) _then;

/// Create a copy of CalendarioFeriado
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nombre = null,Object? cierraClinica = null,}) {
  return _then(CalendarioFeriado(
nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,cierraClinica: null == cierraClinica ? _self.cierraClinica : cierraClinica // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CalendarioFeriado].
extension CalendarioFeriadoPatterns on CalendarioFeriado {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarioFeriado value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarioFeriado() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarioFeriado value)  $default,){
final _that = this;
switch (_that) {
case _CalendarioFeriado():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarioFeriado value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarioFeriado() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nombre,  bool cierraClinica)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarioFeriado() when $default != null:
return $default(_that.nombre,_that.cierraClinica);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nombre,  bool cierraClinica)  $default,) {final _that = this;
switch (_that) {
case _CalendarioFeriado():
return $default(_that.nombre,_that.cierraClinica);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nombre,  bool cierraClinica)?  $default,) {final _that = this;
switch (_that) {
case _CalendarioFeriado() when $default != null:
return $default(_that.nombre,_that.cierraClinica);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CalendarioFeriado implements CalendarioFeriado {
  const _CalendarioFeriado({required this.nombre, this.cierraClinica = true});
  factory _CalendarioFeriado.fromJson(Map<String, dynamic> json) => _$CalendarioFeriadoFromJson(json);

@override final  String nombre;
@override@JsonKey() final  bool cierraClinica;

/// Create a copy of CalendarioFeriado
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarioFeriadoCopyWith<_CalendarioFeriado> get copyWith => __$CalendarioFeriadoCopyWithImpl<_CalendarioFeriado>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CalendarioFeriadoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarioFeriado&&(identical(other.nombre, nombre) || other.nombre == nombre)&&(identical(other.cierraClinica, cierraClinica) || other.cierraClinica == cierraClinica));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,nombre,cierraClinica);
}

@override
String toString() {
    return 'CalendarioFeriado(nombre: $nombre, cierraClinica: $cierraClinica)';
}


}

/// @nodoc
abstract mixin class _$CalendarioFeriadoCopyWith<$Res> implements $CalendarioFeriadoCopyWith<$Res> {
  factory _$CalendarioFeriadoCopyWith(_CalendarioFeriado value, $Res Function(_CalendarioFeriado) _then) = __$CalendarioFeriadoCopyWithImpl;
@override @useResult
$Res call({
 String nombre, bool cierraClinica
});




}
/// @nodoc
class __$CalendarioFeriadoCopyWithImpl<$Res>
    implements _$CalendarioFeriadoCopyWith<$Res> {
  __$CalendarioFeriadoCopyWithImpl(this._self, this._then);

  final _CalendarioFeriado _self;
  final $Res Function(_CalendarioFeriado) _then;

/// Create a copy of CalendarioFeriado
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nombre = null,Object? cierraClinica = null,}) {
  return _then(_CalendarioFeriado(
nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,cierraClinica: null == cierraClinica ? _self.cierraClinica : cierraClinica // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CalendarioDiaFisio {

 int get id; List<CalendarioBloque> get bloques; List<CalendarioAusencia> get ausencias;
/// Create a copy of CalendarioDiaFisio
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarioDiaFisioCopyWith<CalendarioDiaFisio> get copyWith => _$CalendarioDiaFisioCopyWithImpl<CalendarioDiaFisio>(this as CalendarioDiaFisio, _$identity);

  /// Serializes this CalendarioDiaFisio to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CalendarioDiaFisio;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarioDiaFisio&&(identical(other.id, _this.id) || other.id == _this.id)&&const DeepCollectionEquality().equals(other.bloques, _this.bloques)&&const DeepCollectionEquality().equals(other.ausencias, _this.ausencias));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CalendarioDiaFisio;
  return Object.hash(runtimeType,_this.id,const DeepCollectionEquality().hash(_this.bloques),const DeepCollectionEquality().hash(_this.ausencias));
}

@override
String toString() {
  final _this = this as CalendarioDiaFisio;
  return 'CalendarioDiaFisio(id: ${_this.id}, bloques: ${_this.bloques}, ausencias: ${_this.ausencias})';
}


}

/// @nodoc
abstract mixin class $CalendarioDiaFisioCopyWith<$Res>  {
  factory $CalendarioDiaFisioCopyWith(CalendarioDiaFisio value, $Res Function(CalendarioDiaFisio) _then) = _$CalendarioDiaFisioCopyWithImpl;
@useResult
$Res call({
 int id, List<CalendarioBloque> bloques, List<CalendarioAusencia> ausencias
});




}
/// @nodoc
class _$CalendarioDiaFisioCopyWithImpl<$Res>
    implements $CalendarioDiaFisioCopyWith<$Res> {
  _$CalendarioDiaFisioCopyWithImpl(this._self, this._then);

  final CalendarioDiaFisio _self;
  final $Res Function(CalendarioDiaFisio) _then;

/// Create a copy of CalendarioDiaFisio
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? bloques = null,Object? ausencias = null,}) {
  return _then(CalendarioDiaFisio(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,bloques: null == bloques ? _self.bloques : bloques // ignore: cast_nullable_to_non_nullable
as List<CalendarioBloque>,ausencias: null == ausencias ? _self.ausencias : ausencias // ignore: cast_nullable_to_non_nullable
as List<CalendarioAusencia>,
  ));
}

}


/// Adds pattern-matching-related methods to [CalendarioDiaFisio].
extension CalendarioDiaFisioPatterns on CalendarioDiaFisio {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarioDiaFisio value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarioDiaFisio() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarioDiaFisio value)  $default,){
final _that = this;
switch (_that) {
case _CalendarioDiaFisio():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarioDiaFisio value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarioDiaFisio() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  List<CalendarioBloque> bloques,  List<CalendarioAusencia> ausencias)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarioDiaFisio() when $default != null:
return $default(_that.id,_that.bloques,_that.ausencias);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  List<CalendarioBloque> bloques,  List<CalendarioAusencia> ausencias)  $default,) {final _that = this;
switch (_that) {
case _CalendarioDiaFisio():
return $default(_that.id,_that.bloques,_that.ausencias);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  List<CalendarioBloque> bloques,  List<CalendarioAusencia> ausencias)?  $default,) {final _that = this;
switch (_that) {
case _CalendarioDiaFisio() when $default != null:
return $default(_that.id,_that.bloques,_that.ausencias);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CalendarioDiaFisio implements CalendarioDiaFisio {
  const _CalendarioDiaFisio({required this.id,  List<CalendarioBloque> bloques = const <CalendarioBloque>[],  List<CalendarioAusencia> ausencias = const <CalendarioAusencia>[]}): _bloques = bloques,_ausencias = ausencias;
  factory _CalendarioDiaFisio.fromJson(Map<String, dynamic> json) => _$CalendarioDiaFisioFromJson(json);

@override final  int id;
 final  List<CalendarioBloque> _bloques;
@override@JsonKey() List<CalendarioBloque> get bloques {
  if (_bloques is EqualUnmodifiableListView) return _bloques;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bloques);
}

 final  List<CalendarioAusencia> _ausencias;
@override@JsonKey() List<CalendarioAusencia> get ausencias {
  if (_ausencias is EqualUnmodifiableListView) return _ausencias;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ausencias);
}


/// Create a copy of CalendarioDiaFisio
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarioDiaFisioCopyWith<_CalendarioDiaFisio> get copyWith => __$CalendarioDiaFisioCopyWithImpl<_CalendarioDiaFisio>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CalendarioDiaFisioToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarioDiaFisio&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.bloques, _bloques)&&const DeepCollectionEquality().equals(other.ausencias, _ausencias));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_bloques),const DeepCollectionEquality().hash(_ausencias));
}

@override
String toString() {
    return 'CalendarioDiaFisio(id: $id, bloques: $bloques, ausencias: $ausencias)';
}


}

/// @nodoc
abstract mixin class _$CalendarioDiaFisioCopyWith<$Res> implements $CalendarioDiaFisioCopyWith<$Res> {
  factory _$CalendarioDiaFisioCopyWith(_CalendarioDiaFisio value, $Res Function(_CalendarioDiaFisio) _then) = __$CalendarioDiaFisioCopyWithImpl;
@override @useResult
$Res call({
 int id, List<CalendarioBloque> bloques, List<CalendarioAusencia> ausencias
});




}
/// @nodoc
class __$CalendarioDiaFisioCopyWithImpl<$Res>
    implements _$CalendarioDiaFisioCopyWith<$Res> {
  __$CalendarioDiaFisioCopyWithImpl(this._self, this._then);

  final _CalendarioDiaFisio _self;
  final $Res Function(_CalendarioDiaFisio) _then;

/// Create a copy of CalendarioDiaFisio
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? bloques = null,Object? ausencias = null,}) {
  return _then(_CalendarioDiaFisio(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,bloques: null == bloques ? _self._bloques : bloques // ignore: cast_nullable_to_non_nullable
as List<CalendarioBloque>,ausencias: null == ausencias ? _self._ausencias : ausencias // ignore: cast_nullable_to_non_nullable
as List<CalendarioAusencia>,
  ));
}


}


/// @nodoc
mixin _$CalendarioBloque {

 String get inicio; String get fin; List<CalendarioDescanso> get descansos;
/// Create a copy of CalendarioBloque
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarioBloqueCopyWith<CalendarioBloque> get copyWith => _$CalendarioBloqueCopyWithImpl<CalendarioBloque>(this as CalendarioBloque, _$identity);

  /// Serializes this CalendarioBloque to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CalendarioBloque;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarioBloque&&(identical(other.inicio, _this.inicio) || other.inicio == _this.inicio)&&(identical(other.fin, _this.fin) || other.fin == _this.fin)&&const DeepCollectionEquality().equals(other.descansos, _this.descansos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CalendarioBloque;
  return Object.hash(runtimeType,_this.inicio,_this.fin,const DeepCollectionEquality().hash(_this.descansos));
}

@override
String toString() {
  final _this = this as CalendarioBloque;
  return 'CalendarioBloque(inicio: ${_this.inicio}, fin: ${_this.fin}, descansos: ${_this.descansos})';
}


}

/// @nodoc
abstract mixin class $CalendarioBloqueCopyWith<$Res>  {
  factory $CalendarioBloqueCopyWith(CalendarioBloque value, $Res Function(CalendarioBloque) _then) = _$CalendarioBloqueCopyWithImpl;
@useResult
$Res call({
 String inicio, String fin, List<CalendarioDescanso> descansos
});




}
/// @nodoc
class _$CalendarioBloqueCopyWithImpl<$Res>
    implements $CalendarioBloqueCopyWith<$Res> {
  _$CalendarioBloqueCopyWithImpl(this._self, this._then);

  final CalendarioBloque _self;
  final $Res Function(CalendarioBloque) _then;

/// Create a copy of CalendarioBloque
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inicio = null,Object? fin = null,Object? descansos = null,}) {
  return _then(CalendarioBloque(
inicio: null == inicio ? _self.inicio : inicio // ignore: cast_nullable_to_non_nullable
as String,fin: null == fin ? _self.fin : fin // ignore: cast_nullable_to_non_nullable
as String,descansos: null == descansos ? _self.descansos : descansos // ignore: cast_nullable_to_non_nullable
as List<CalendarioDescanso>,
  ));
}

}


/// Adds pattern-matching-related methods to [CalendarioBloque].
extension CalendarioBloquePatterns on CalendarioBloque {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarioBloque value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarioBloque() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarioBloque value)  $default,){
final _that = this;
switch (_that) {
case _CalendarioBloque():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarioBloque value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarioBloque() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String inicio,  String fin,  List<CalendarioDescanso> descansos)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarioBloque() when $default != null:
return $default(_that.inicio,_that.fin,_that.descansos);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String inicio,  String fin,  List<CalendarioDescanso> descansos)  $default,) {final _that = this;
switch (_that) {
case _CalendarioBloque():
return $default(_that.inicio,_that.fin,_that.descansos);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String inicio,  String fin,  List<CalendarioDescanso> descansos)?  $default,) {final _that = this;
switch (_that) {
case _CalendarioBloque() when $default != null:
return $default(_that.inicio,_that.fin,_that.descansos);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CalendarioBloque implements CalendarioBloque {
  const _CalendarioBloque({required this.inicio, required this.fin,  List<CalendarioDescanso> descansos = const <CalendarioDescanso>[]}): _descansos = descansos;
  factory _CalendarioBloque.fromJson(Map<String, dynamic> json) => _$CalendarioBloqueFromJson(json);

@override final  String inicio;
@override final  String fin;
 final  List<CalendarioDescanso> _descansos;
@override@JsonKey() List<CalendarioDescanso> get descansos {
  if (_descansos is EqualUnmodifiableListView) return _descansos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_descansos);
}


/// Create a copy of CalendarioBloque
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarioBloqueCopyWith<_CalendarioBloque> get copyWith => __$CalendarioBloqueCopyWithImpl<_CalendarioBloque>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CalendarioBloqueToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarioBloque&&(identical(other.inicio, inicio) || other.inicio == inicio)&&(identical(other.fin, fin) || other.fin == fin)&&const DeepCollectionEquality().equals(other.descansos, _descansos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,inicio,fin,const DeepCollectionEquality().hash(_descansos));
}

@override
String toString() {
    return 'CalendarioBloque(inicio: $inicio, fin: $fin, descansos: $descansos)';
}


}

/// @nodoc
abstract mixin class _$CalendarioBloqueCopyWith<$Res> implements $CalendarioBloqueCopyWith<$Res> {
  factory _$CalendarioBloqueCopyWith(_CalendarioBloque value, $Res Function(_CalendarioBloque) _then) = __$CalendarioBloqueCopyWithImpl;
@override @useResult
$Res call({
 String inicio, String fin, List<CalendarioDescanso> descansos
});




}
/// @nodoc
class __$CalendarioBloqueCopyWithImpl<$Res>
    implements _$CalendarioBloqueCopyWith<$Res> {
  __$CalendarioBloqueCopyWithImpl(this._self, this._then);

  final _CalendarioBloque _self;
  final $Res Function(_CalendarioBloque) _then;

/// Create a copy of CalendarioBloque
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? inicio = null,Object? fin = null,Object? descansos = null,}) {
  return _then(_CalendarioBloque(
inicio: null == inicio ? _self.inicio : inicio // ignore: cast_nullable_to_non_nullable
as String,fin: null == fin ? _self.fin : fin // ignore: cast_nullable_to_non_nullable
as String,descansos: null == descansos ? _self._descansos : descansos // ignore: cast_nullable_to_non_nullable
as List<CalendarioDescanso>,
  ));
}


}


/// @nodoc
mixin _$CalendarioDescanso {

 String get inicio; String get fin; String? get descripcion;
/// Create a copy of CalendarioDescanso
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarioDescansoCopyWith<CalendarioDescanso> get copyWith => _$CalendarioDescansoCopyWithImpl<CalendarioDescanso>(this as CalendarioDescanso, _$identity);

  /// Serializes this CalendarioDescanso to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CalendarioDescanso;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarioDescanso&&(identical(other.inicio, _this.inicio) || other.inicio == _this.inicio)&&(identical(other.fin, _this.fin) || other.fin == _this.fin)&&(identical(other.descripcion, _this.descripcion) || other.descripcion == _this.descripcion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CalendarioDescanso;
  return Object.hash(runtimeType,_this.inicio,_this.fin,_this.descripcion);
}

@override
String toString() {
  final _this = this as CalendarioDescanso;
  return 'CalendarioDescanso(inicio: ${_this.inicio}, fin: ${_this.fin}, descripcion: ${_this.descripcion})';
}


}

/// @nodoc
abstract mixin class $CalendarioDescansoCopyWith<$Res>  {
  factory $CalendarioDescansoCopyWith(CalendarioDescanso value, $Res Function(CalendarioDescanso) _then) = _$CalendarioDescansoCopyWithImpl;
@useResult
$Res call({
 String inicio, String fin, String? descripcion
});




}
/// @nodoc
class _$CalendarioDescansoCopyWithImpl<$Res>
    implements $CalendarioDescansoCopyWith<$Res> {
  _$CalendarioDescansoCopyWithImpl(this._self, this._then);

  final CalendarioDescanso _self;
  final $Res Function(CalendarioDescanso) _then;

/// Create a copy of CalendarioDescanso
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inicio = null,Object? fin = null,Object? descripcion = freezed,}) {
  return _then(CalendarioDescanso(
inicio: null == inicio ? _self.inicio : inicio // ignore: cast_nullable_to_non_nullable
as String,fin: null == fin ? _self.fin : fin // ignore: cast_nullable_to_non_nullable
as String,descripcion: freezed == descripcion ? _self.descripcion : descripcion // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CalendarioDescanso].
extension CalendarioDescansoPatterns on CalendarioDescanso {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarioDescanso value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarioDescanso() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarioDescanso value)  $default,){
final _that = this;
switch (_that) {
case _CalendarioDescanso():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarioDescanso value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarioDescanso() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String inicio,  String fin,  String? descripcion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarioDescanso() when $default != null:
return $default(_that.inicio,_that.fin,_that.descripcion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String inicio,  String fin,  String? descripcion)  $default,) {final _that = this;
switch (_that) {
case _CalendarioDescanso():
return $default(_that.inicio,_that.fin,_that.descripcion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String inicio,  String fin,  String? descripcion)?  $default,) {final _that = this;
switch (_that) {
case _CalendarioDescanso() when $default != null:
return $default(_that.inicio,_that.fin,_that.descripcion);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CalendarioDescanso implements CalendarioDescanso {
  const _CalendarioDescanso({required this.inicio, required this.fin, this.descripcion});
  factory _CalendarioDescanso.fromJson(Map<String, dynamic> json) => _$CalendarioDescansoFromJson(json);

@override final  String inicio;
@override final  String fin;
@override final  String? descripcion;

/// Create a copy of CalendarioDescanso
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarioDescansoCopyWith<_CalendarioDescanso> get copyWith => __$CalendarioDescansoCopyWithImpl<_CalendarioDescanso>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CalendarioDescansoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarioDescanso&&(identical(other.inicio, inicio) || other.inicio == inicio)&&(identical(other.fin, fin) || other.fin == fin)&&(identical(other.descripcion, descripcion) || other.descripcion == descripcion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,inicio,fin,descripcion);
}

@override
String toString() {
    return 'CalendarioDescanso(inicio: $inicio, fin: $fin, descripcion: $descripcion)';
}


}

/// @nodoc
abstract mixin class _$CalendarioDescansoCopyWith<$Res> implements $CalendarioDescansoCopyWith<$Res> {
  factory _$CalendarioDescansoCopyWith(_CalendarioDescanso value, $Res Function(_CalendarioDescanso) _then) = __$CalendarioDescansoCopyWithImpl;
@override @useResult
$Res call({
 String inicio, String fin, String? descripcion
});




}
/// @nodoc
class __$CalendarioDescansoCopyWithImpl<$Res>
    implements _$CalendarioDescansoCopyWith<$Res> {
  __$CalendarioDescansoCopyWithImpl(this._self, this._then);

  final _CalendarioDescanso _self;
  final $Res Function(_CalendarioDescanso) _then;

/// Create a copy of CalendarioDescanso
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? inicio = null,Object? fin = null,Object? descripcion = freezed,}) {
  return _then(_CalendarioDescanso(
inicio: null == inicio ? _self.inicio : inicio // ignore: cast_nullable_to_non_nullable
as String,fin: null == fin ? _self.fin : fin // ignore: cast_nullable_to_non_nullable
as String,descripcion: freezed == descripcion ? _self.descripcion : descripcion // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CalendarioAusencia {

 String get inicio; String get fin; String? get motivo;
/// Create a copy of CalendarioAusencia
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarioAusenciaCopyWith<CalendarioAusencia> get copyWith => _$CalendarioAusenciaCopyWithImpl<CalendarioAusencia>(this as CalendarioAusencia, _$identity);

  /// Serializes this CalendarioAusencia to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CalendarioAusencia;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarioAusencia&&(identical(other.inicio, _this.inicio) || other.inicio == _this.inicio)&&(identical(other.fin, _this.fin) || other.fin == _this.fin)&&(identical(other.motivo, _this.motivo) || other.motivo == _this.motivo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CalendarioAusencia;
  return Object.hash(runtimeType,_this.inicio,_this.fin,_this.motivo);
}

@override
String toString() {
  final _this = this as CalendarioAusencia;
  return 'CalendarioAusencia(inicio: ${_this.inicio}, fin: ${_this.fin}, motivo: ${_this.motivo})';
}


}

/// @nodoc
abstract mixin class $CalendarioAusenciaCopyWith<$Res>  {
  factory $CalendarioAusenciaCopyWith(CalendarioAusencia value, $Res Function(CalendarioAusencia) _then) = _$CalendarioAusenciaCopyWithImpl;
@useResult
$Res call({
 String inicio, String fin, String? motivo
});




}
/// @nodoc
class _$CalendarioAusenciaCopyWithImpl<$Res>
    implements $CalendarioAusenciaCopyWith<$Res> {
  _$CalendarioAusenciaCopyWithImpl(this._self, this._then);

  final CalendarioAusencia _self;
  final $Res Function(CalendarioAusencia) _then;

/// Create a copy of CalendarioAusencia
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inicio = null,Object? fin = null,Object? motivo = freezed,}) {
  return _then(CalendarioAusencia(
inicio: null == inicio ? _self.inicio : inicio // ignore: cast_nullable_to_non_nullable
as String,fin: null == fin ? _self.fin : fin // ignore: cast_nullable_to_non_nullable
as String,motivo: freezed == motivo ? _self.motivo : motivo // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CalendarioAusencia].
extension CalendarioAusenciaPatterns on CalendarioAusencia {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarioAusencia value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarioAusencia() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarioAusencia value)  $default,){
final _that = this;
switch (_that) {
case _CalendarioAusencia():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarioAusencia value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarioAusencia() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String inicio,  String fin,  String? motivo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarioAusencia() when $default != null:
return $default(_that.inicio,_that.fin,_that.motivo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String inicio,  String fin,  String? motivo)  $default,) {final _that = this;
switch (_that) {
case _CalendarioAusencia():
return $default(_that.inicio,_that.fin,_that.motivo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String inicio,  String fin,  String? motivo)?  $default,) {final _that = this;
switch (_that) {
case _CalendarioAusencia() when $default != null:
return $default(_that.inicio,_that.fin,_that.motivo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CalendarioAusencia implements CalendarioAusencia {
  const _CalendarioAusencia({required this.inicio, required this.fin, this.motivo});
  factory _CalendarioAusencia.fromJson(Map<String, dynamic> json) => _$CalendarioAusenciaFromJson(json);

@override final  String inicio;
@override final  String fin;
@override final  String? motivo;

/// Create a copy of CalendarioAusencia
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarioAusenciaCopyWith<_CalendarioAusencia> get copyWith => __$CalendarioAusenciaCopyWithImpl<_CalendarioAusencia>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CalendarioAusenciaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarioAusencia&&(identical(other.inicio, inicio) || other.inicio == inicio)&&(identical(other.fin, fin) || other.fin == fin)&&(identical(other.motivo, motivo) || other.motivo == motivo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,inicio,fin,motivo);
}

@override
String toString() {
    return 'CalendarioAusencia(inicio: $inicio, fin: $fin, motivo: $motivo)';
}


}

/// @nodoc
abstract mixin class _$CalendarioAusenciaCopyWith<$Res> implements $CalendarioAusenciaCopyWith<$Res> {
  factory _$CalendarioAusenciaCopyWith(_CalendarioAusencia value, $Res Function(_CalendarioAusencia) _then) = __$CalendarioAusenciaCopyWithImpl;
@override @useResult
$Res call({
 String inicio, String fin, String? motivo
});




}
/// @nodoc
class __$CalendarioAusenciaCopyWithImpl<$Res>
    implements _$CalendarioAusenciaCopyWith<$Res> {
  __$CalendarioAusenciaCopyWithImpl(this._self, this._then);

  final _CalendarioAusencia _self;
  final $Res Function(_CalendarioAusencia) _then;

/// Create a copy of CalendarioAusencia
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? inicio = null,Object? fin = null,Object? motivo = freezed,}) {
  return _then(_CalendarioAusencia(
inicio: null == inicio ? _self.inicio : inicio // ignore: cast_nullable_to_non_nullable
as String,fin: null == fin ? _self.fin : fin // ignore: cast_nullable_to_non_nullable
as String,motivo: freezed == motivo ? _self.motivo : motivo // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
