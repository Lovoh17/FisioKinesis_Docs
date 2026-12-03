// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'paciente.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ContactoPersona {

 String get tipo; String get valor; bool get esWhatsapp; bool get esPrincipal;
/// Create a copy of ContactoPersona
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactoPersonaCopyWith<ContactoPersona> get copyWith => _$ContactoPersonaCopyWithImpl<ContactoPersona>(this as ContactoPersona, _$identity);

  /// Serializes this ContactoPersona to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ContactoPersona;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactoPersona&&(identical(other.tipo, _this.tipo) || other.tipo == _this.tipo)&&(identical(other.valor, _this.valor) || other.valor == _this.valor)&&(identical(other.esWhatsapp, _this.esWhatsapp) || other.esWhatsapp == _this.esWhatsapp)&&(identical(other.esPrincipal, _this.esPrincipal) || other.esPrincipal == _this.esPrincipal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ContactoPersona;
  return Object.hash(runtimeType,_this.tipo,_this.valor,_this.esWhatsapp,_this.esPrincipal);
}

@override
String toString() {
  final _this = this as ContactoPersona;
  return 'ContactoPersona(tipo: ${_this.tipo}, valor: ${_this.valor}, esWhatsapp: ${_this.esWhatsapp}, esPrincipal: ${_this.esPrincipal})';
}


}

/// @nodoc
abstract mixin class $ContactoPersonaCopyWith<$Res>  {
  factory $ContactoPersonaCopyWith(ContactoPersona value, $Res Function(ContactoPersona) _then) = _$ContactoPersonaCopyWithImpl;
@useResult
$Res call({
 String tipo, String valor, bool esWhatsapp, bool esPrincipal
});




}
/// @nodoc
class _$ContactoPersonaCopyWithImpl<$Res>
    implements $ContactoPersonaCopyWith<$Res> {
  _$ContactoPersonaCopyWithImpl(this._self, this._then);

  final ContactoPersona _self;
  final $Res Function(ContactoPersona) _then;

/// Create a copy of ContactoPersona
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tipo = null,Object? valor = null,Object? esWhatsapp = null,Object? esPrincipal = null,}) {
  return _then(ContactoPersona(
tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as String,valor: null == valor ? _self.valor : valor // ignore: cast_nullable_to_non_nullable
as String,esWhatsapp: null == esWhatsapp ? _self.esWhatsapp : esWhatsapp // ignore: cast_nullable_to_non_nullable
as bool,esPrincipal: null == esPrincipal ? _self.esPrincipal : esPrincipal // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ContactoPersona].
extension ContactoPersonaPatterns on ContactoPersona {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactoPersona value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactoPersona() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactoPersona value)  $default,){
final _that = this;
switch (_that) {
case _ContactoPersona():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactoPersona value)?  $default,){
final _that = this;
switch (_that) {
case _ContactoPersona() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String tipo,  String valor,  bool esWhatsapp,  bool esPrincipal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactoPersona() when $default != null:
return $default(_that.tipo,_that.valor,_that.esWhatsapp,_that.esPrincipal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String tipo,  String valor,  bool esWhatsapp,  bool esPrincipal)  $default,) {final _that = this;
switch (_that) {
case _ContactoPersona():
return $default(_that.tipo,_that.valor,_that.esWhatsapp,_that.esPrincipal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String tipo,  String valor,  bool esWhatsapp,  bool esPrincipal)?  $default,) {final _that = this;
switch (_that) {
case _ContactoPersona() when $default != null:
return $default(_that.tipo,_that.valor,_that.esWhatsapp,_that.esPrincipal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContactoPersona implements ContactoPersona {
  const _ContactoPersona({required this.tipo, required this.valor, this.esWhatsapp = false, this.esPrincipal = false});
  factory _ContactoPersona.fromJson(Map<String, dynamic> json) => _$ContactoPersonaFromJson(json);

@override final  String tipo;
@override final  String valor;
@override@JsonKey() final  bool esWhatsapp;
@override@JsonKey() final  bool esPrincipal;

/// Create a copy of ContactoPersona
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactoPersonaCopyWith<_ContactoPersona> get copyWith => __$ContactoPersonaCopyWithImpl<_ContactoPersona>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContactoPersonaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactoPersona&&(identical(other.tipo, tipo) || other.tipo == tipo)&&(identical(other.valor, valor) || other.valor == valor)&&(identical(other.esWhatsapp, esWhatsapp) || other.esWhatsapp == esWhatsapp)&&(identical(other.esPrincipal, esPrincipal) || other.esPrincipal == esPrincipal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,tipo,valor,esWhatsapp,esPrincipal);
}

@override
String toString() {
    return 'ContactoPersona(tipo: $tipo, valor: $valor, esWhatsapp: $esWhatsapp, esPrincipal: $esPrincipal)';
}


}

/// @nodoc
abstract mixin class _$ContactoPersonaCopyWith<$Res> implements $ContactoPersonaCopyWith<$Res> {
  factory _$ContactoPersonaCopyWith(_ContactoPersona value, $Res Function(_ContactoPersona) _then) = __$ContactoPersonaCopyWithImpl;
@override @useResult
$Res call({
 String tipo, String valor, bool esWhatsapp, bool esPrincipal
});




}
/// @nodoc
class __$ContactoPersonaCopyWithImpl<$Res>
    implements _$ContactoPersonaCopyWith<$Res> {
  __$ContactoPersonaCopyWithImpl(this._self, this._then);

  final _ContactoPersona _self;
  final $Res Function(_ContactoPersona) _then;

/// Create a copy of ContactoPersona
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tipo = null,Object? valor = null,Object? esWhatsapp = null,Object? esPrincipal = null,}) {
  return _then(_ContactoPersona(
tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as String,valor: null == valor ? _self.valor : valor // ignore: cast_nullable_to_non_nullable
as String,esWhatsapp: null == esWhatsapp ? _self.esWhatsapp : esWhatsapp // ignore: cast_nullable_to_non_nullable
as bool,esPrincipal: null == esPrincipal ? _self.esPrincipal : esPrincipal // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CondicionPaciente {

 int get id; String get tipo; String get descripcion; String? get fecha;
/// Create a copy of CondicionPaciente
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CondicionPacienteCopyWith<CondicionPaciente> get copyWith => _$CondicionPacienteCopyWithImpl<CondicionPaciente>(this as CondicionPaciente, _$identity);

  /// Serializes this CondicionPaciente to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CondicionPaciente;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CondicionPaciente&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.tipo, _this.tipo) || other.tipo == _this.tipo)&&(identical(other.descripcion, _this.descripcion) || other.descripcion == _this.descripcion)&&(identical(other.fecha, _this.fecha) || other.fecha == _this.fecha));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CondicionPaciente;
  return Object.hash(runtimeType,_this.id,_this.tipo,_this.descripcion,_this.fecha);
}

@override
String toString() {
  final _this = this as CondicionPaciente;
  return 'CondicionPaciente(id: ${_this.id}, tipo: ${_this.tipo}, descripcion: ${_this.descripcion}, fecha: ${_this.fecha})';
}


}

/// @nodoc
abstract mixin class $CondicionPacienteCopyWith<$Res>  {
  factory $CondicionPacienteCopyWith(CondicionPaciente value, $Res Function(CondicionPaciente) _then) = _$CondicionPacienteCopyWithImpl;
@useResult
$Res call({
 int id, String tipo, String descripcion, String? fecha
});




}
/// @nodoc
class _$CondicionPacienteCopyWithImpl<$Res>
    implements $CondicionPacienteCopyWith<$Res> {
  _$CondicionPacienteCopyWithImpl(this._self, this._then);

  final CondicionPaciente _self;
  final $Res Function(CondicionPaciente) _then;

/// Create a copy of CondicionPaciente
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tipo = null,Object? descripcion = null,Object? fecha = freezed,}) {
  return _then(CondicionPaciente(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as String,descripcion: null == descripcion ? _self.descripcion : descripcion // ignore: cast_nullable_to_non_nullable
as String,fecha: freezed == fecha ? _self.fecha : fecha // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CondicionPaciente].
extension CondicionPacientePatterns on CondicionPaciente {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CondicionPaciente value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CondicionPaciente() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CondicionPaciente value)  $default,){
final _that = this;
switch (_that) {
case _CondicionPaciente():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CondicionPaciente value)?  $default,){
final _that = this;
switch (_that) {
case _CondicionPaciente() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String tipo,  String descripcion,  String? fecha)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CondicionPaciente() when $default != null:
return $default(_that.id,_that.tipo,_that.descripcion,_that.fecha);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String tipo,  String descripcion,  String? fecha)  $default,) {final _that = this;
switch (_that) {
case _CondicionPaciente():
return $default(_that.id,_that.tipo,_that.descripcion,_that.fecha);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String tipo,  String descripcion,  String? fecha)?  $default,) {final _that = this;
switch (_that) {
case _CondicionPaciente() when $default != null:
return $default(_that.id,_that.tipo,_that.descripcion,_that.fecha);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CondicionPaciente implements CondicionPaciente {
  const _CondicionPaciente({required this.id, required this.tipo, required this.descripcion, this.fecha});
  factory _CondicionPaciente.fromJson(Map<String, dynamic> json) => _$CondicionPacienteFromJson(json);

@override final  int id;
@override final  String tipo;
@override final  String descripcion;
@override final  String? fecha;

/// Create a copy of CondicionPaciente
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CondicionPacienteCopyWith<_CondicionPaciente> get copyWith => __$CondicionPacienteCopyWithImpl<_CondicionPaciente>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CondicionPacienteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CondicionPaciente&&(identical(other.id, id) || other.id == id)&&(identical(other.tipo, tipo) || other.tipo == tipo)&&(identical(other.descripcion, descripcion) || other.descripcion == descripcion)&&(identical(other.fecha, fecha) || other.fecha == fecha));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,tipo,descripcion,fecha);
}

@override
String toString() {
    return 'CondicionPaciente(id: $id, tipo: $tipo, descripcion: $descripcion, fecha: $fecha)';
}


}

/// @nodoc
abstract mixin class _$CondicionPacienteCopyWith<$Res> implements $CondicionPacienteCopyWith<$Res> {
  factory _$CondicionPacienteCopyWith(_CondicionPaciente value, $Res Function(_CondicionPaciente) _then) = __$CondicionPacienteCopyWithImpl;
@override @useResult
$Res call({
 int id, String tipo, String descripcion, String? fecha
});




}
/// @nodoc
class __$CondicionPacienteCopyWithImpl<$Res>
    implements _$CondicionPacienteCopyWith<$Res> {
  __$CondicionPacienteCopyWithImpl(this._self, this._then);

  final _CondicionPaciente _self;
  final $Res Function(_CondicionPaciente) _then;

/// Create a copy of CondicionPaciente
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tipo = null,Object? descripcion = null,Object? fecha = freezed,}) {
  return _then(_CondicionPaciente(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as String,descripcion: null == descripcion ? _self.descripcion : descripcion // ignore: cast_nullable_to_non_nullable
as String,fecha: freezed == fecha ? _self.fecha : fecha // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ContactoEmergencia {

 String get nombre; String get parentesco; String get telefono;
/// Create a copy of ContactoEmergencia
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactoEmergenciaCopyWith<ContactoEmergencia> get copyWith => _$ContactoEmergenciaCopyWithImpl<ContactoEmergencia>(this as ContactoEmergencia, _$identity);

  /// Serializes this ContactoEmergencia to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ContactoEmergencia;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactoEmergencia&&(identical(other.nombre, _this.nombre) || other.nombre == _this.nombre)&&(identical(other.parentesco, _this.parentesco) || other.parentesco == _this.parentesco)&&(identical(other.telefono, _this.telefono) || other.telefono == _this.telefono));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ContactoEmergencia;
  return Object.hash(runtimeType,_this.nombre,_this.parentesco,_this.telefono);
}

@override
String toString() {
  final _this = this as ContactoEmergencia;
  return 'ContactoEmergencia(nombre: ${_this.nombre}, parentesco: ${_this.parentesco}, telefono: ${_this.telefono})';
}


}

/// @nodoc
abstract mixin class $ContactoEmergenciaCopyWith<$Res>  {
  factory $ContactoEmergenciaCopyWith(ContactoEmergencia value, $Res Function(ContactoEmergencia) _then) = _$ContactoEmergenciaCopyWithImpl;
@useResult
$Res call({
 String nombre, String parentesco, String telefono
});




}
/// @nodoc
class _$ContactoEmergenciaCopyWithImpl<$Res>
    implements $ContactoEmergenciaCopyWith<$Res> {
  _$ContactoEmergenciaCopyWithImpl(this._self, this._then);

  final ContactoEmergencia _self;
  final $Res Function(ContactoEmergencia) _then;

/// Create a copy of ContactoEmergencia
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nombre = null,Object? parentesco = null,Object? telefono = null,}) {
  return _then(ContactoEmergencia(
nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,parentesco: null == parentesco ? _self.parentesco : parentesco // ignore: cast_nullable_to_non_nullable
as String,telefono: null == telefono ? _self.telefono : telefono // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ContactoEmergencia].
extension ContactoEmergenciaPatterns on ContactoEmergencia {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactoEmergencia value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactoEmergencia() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactoEmergencia value)  $default,){
final _that = this;
switch (_that) {
case _ContactoEmergencia():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactoEmergencia value)?  $default,){
final _that = this;
switch (_that) {
case _ContactoEmergencia() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nombre,  String parentesco,  String telefono)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactoEmergencia() when $default != null:
return $default(_that.nombre,_that.parentesco,_that.telefono);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nombre,  String parentesco,  String telefono)  $default,) {final _that = this;
switch (_that) {
case _ContactoEmergencia():
return $default(_that.nombre,_that.parentesco,_that.telefono);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nombre,  String parentesco,  String telefono)?  $default,) {final _that = this;
switch (_that) {
case _ContactoEmergencia() when $default != null:
return $default(_that.nombre,_that.parentesco,_that.telefono);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContactoEmergencia implements ContactoEmergencia {
  const _ContactoEmergencia({required this.nombre, required this.parentesco, required this.telefono});
  factory _ContactoEmergencia.fromJson(Map<String, dynamic> json) => _$ContactoEmergenciaFromJson(json);

@override final  String nombre;
@override final  String parentesco;
@override final  String telefono;

/// Create a copy of ContactoEmergencia
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactoEmergenciaCopyWith<_ContactoEmergencia> get copyWith => __$ContactoEmergenciaCopyWithImpl<_ContactoEmergencia>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContactoEmergenciaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactoEmergencia&&(identical(other.nombre, nombre) || other.nombre == nombre)&&(identical(other.parentesco, parentesco) || other.parentesco == parentesco)&&(identical(other.telefono, telefono) || other.telefono == telefono));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,nombre,parentesco,telefono);
}

@override
String toString() {
    return 'ContactoEmergencia(nombre: $nombre, parentesco: $parentesco, telefono: $telefono)';
}


}

/// @nodoc
abstract mixin class _$ContactoEmergenciaCopyWith<$Res> implements $ContactoEmergenciaCopyWith<$Res> {
  factory _$ContactoEmergenciaCopyWith(_ContactoEmergencia value, $Res Function(_ContactoEmergencia) _then) = __$ContactoEmergenciaCopyWithImpl;
@override @useResult
$Res call({
 String nombre, String parentesco, String telefono
});




}
/// @nodoc
class __$ContactoEmergenciaCopyWithImpl<$Res>
    implements _$ContactoEmergenciaCopyWith<$Res> {
  __$ContactoEmergenciaCopyWithImpl(this._self, this._then);

  final _ContactoEmergencia _self;
  final $Res Function(_ContactoEmergencia) _then;

/// Create a copy of ContactoEmergencia
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nombre = null,Object? parentesco = null,Object? telefono = null,}) {
  return _then(_ContactoEmergencia(
nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,parentesco: null == parentesco ? _self.parentesco : parentesco // ignore: cast_nullable_to_non_nullable
as String,telefono: null == telefono ? _self.telefono : telefono // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$DireccionPaciente {

 int get id; String? get alias; String get linea1; String? get referencia; int? get zona; int? get municipioId; bool get esPrincipal;
/// Create a copy of DireccionPaciente
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DireccionPacienteCopyWith<DireccionPaciente> get copyWith => _$DireccionPacienteCopyWithImpl<DireccionPaciente>(this as DireccionPaciente, _$identity);

  /// Serializes this DireccionPaciente to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DireccionPaciente;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DireccionPaciente&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.alias, _this.alias) || other.alias == _this.alias)&&(identical(other.linea1, _this.linea1) || other.linea1 == _this.linea1)&&(identical(other.referencia, _this.referencia) || other.referencia == _this.referencia)&&(identical(other.zona, _this.zona) || other.zona == _this.zona)&&(identical(other.municipioId, _this.municipioId) || other.municipioId == _this.municipioId)&&(identical(other.esPrincipal, _this.esPrincipal) || other.esPrincipal == _this.esPrincipal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DireccionPaciente;
  return Object.hash(runtimeType,_this.id,_this.alias,_this.linea1,_this.referencia,_this.zona,_this.municipioId,_this.esPrincipal);
}

@override
String toString() {
  final _this = this as DireccionPaciente;
  return 'DireccionPaciente(id: ${_this.id}, alias: ${_this.alias}, linea1: ${_this.linea1}, referencia: ${_this.referencia}, zona: ${_this.zona}, municipioId: ${_this.municipioId}, esPrincipal: ${_this.esPrincipal})';
}


}

/// @nodoc
abstract mixin class $DireccionPacienteCopyWith<$Res>  {
  factory $DireccionPacienteCopyWith(DireccionPaciente value, $Res Function(DireccionPaciente) _then) = _$DireccionPacienteCopyWithImpl;
@useResult
$Res call({
 int id, String? alias, String linea1, String? referencia, int? zona, int? municipioId, bool esPrincipal
});




}
/// @nodoc
class _$DireccionPacienteCopyWithImpl<$Res>
    implements $DireccionPacienteCopyWith<$Res> {
  _$DireccionPacienteCopyWithImpl(this._self, this._then);

  final DireccionPaciente _self;
  final $Res Function(DireccionPaciente) _then;

/// Create a copy of DireccionPaciente
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? alias = freezed,Object? linea1 = null,Object? referencia = freezed,Object? zona = freezed,Object? municipioId = freezed,Object? esPrincipal = null,}) {
  return _then(DireccionPaciente(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,alias: freezed == alias ? _self.alias : alias // ignore: cast_nullable_to_non_nullable
as String?,linea1: null == linea1 ? _self.linea1 : linea1 // ignore: cast_nullable_to_non_nullable
as String,referencia: freezed == referencia ? _self.referencia : referencia // ignore: cast_nullable_to_non_nullable
as String?,zona: freezed == zona ? _self.zona : zona // ignore: cast_nullable_to_non_nullable
as int?,municipioId: freezed == municipioId ? _self.municipioId : municipioId // ignore: cast_nullable_to_non_nullable
as int?,esPrincipal: null == esPrincipal ? _self.esPrincipal : esPrincipal // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DireccionPaciente].
extension DireccionPacientePatterns on DireccionPaciente {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DireccionPaciente value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DireccionPaciente() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DireccionPaciente value)  $default,){
final _that = this;
switch (_that) {
case _DireccionPaciente():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DireccionPaciente value)?  $default,){
final _that = this;
switch (_that) {
case _DireccionPaciente() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String? alias,  String linea1,  String? referencia,  int? zona,  int? municipioId,  bool esPrincipal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DireccionPaciente() when $default != null:
return $default(_that.id,_that.alias,_that.linea1,_that.referencia,_that.zona,_that.municipioId,_that.esPrincipal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String? alias,  String linea1,  String? referencia,  int? zona,  int? municipioId,  bool esPrincipal)  $default,) {final _that = this;
switch (_that) {
case _DireccionPaciente():
return $default(_that.id,_that.alias,_that.linea1,_that.referencia,_that.zona,_that.municipioId,_that.esPrincipal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String? alias,  String linea1,  String? referencia,  int? zona,  int? municipioId,  bool esPrincipal)?  $default,) {final _that = this;
switch (_that) {
case _DireccionPaciente() when $default != null:
return $default(_that.id,_that.alias,_that.linea1,_that.referencia,_that.zona,_that.municipioId,_that.esPrincipal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DireccionPaciente implements DireccionPaciente {
  const _DireccionPaciente({required this.id, this.alias, required this.linea1, this.referencia, this.zona, this.municipioId, this.esPrincipal = false});
  factory _DireccionPaciente.fromJson(Map<String, dynamic> json) => _$DireccionPacienteFromJson(json);

@override final  int id;
@override final  String? alias;
@override final  String linea1;
@override final  String? referencia;
@override final  int? zona;
@override final  int? municipioId;
@override@JsonKey() final  bool esPrincipal;

/// Create a copy of DireccionPaciente
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DireccionPacienteCopyWith<_DireccionPaciente> get copyWith => __$DireccionPacienteCopyWithImpl<_DireccionPaciente>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DireccionPacienteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DireccionPaciente&&(identical(other.id, id) || other.id == id)&&(identical(other.alias, alias) || other.alias == alias)&&(identical(other.linea1, linea1) || other.linea1 == linea1)&&(identical(other.referencia, referencia) || other.referencia == referencia)&&(identical(other.zona, zona) || other.zona == zona)&&(identical(other.municipioId, municipioId) || other.municipioId == municipioId)&&(identical(other.esPrincipal, esPrincipal) || other.esPrincipal == esPrincipal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,alias,linea1,referencia,zona,municipioId,esPrincipal);
}

@override
String toString() {
    return 'DireccionPaciente(id: $id, alias: $alias, linea1: $linea1, referencia: $referencia, zona: $zona, municipioId: $municipioId, esPrincipal: $esPrincipal)';
}


}

/// @nodoc
abstract mixin class _$DireccionPacienteCopyWith<$Res> implements $DireccionPacienteCopyWith<$Res> {
  factory _$DireccionPacienteCopyWith(_DireccionPaciente value, $Res Function(_DireccionPaciente) _then) = __$DireccionPacienteCopyWithImpl;
@override @useResult
$Res call({
 int id, String? alias, String linea1, String? referencia, int? zona, int? municipioId, bool esPrincipal
});




}
/// @nodoc
class __$DireccionPacienteCopyWithImpl<$Res>
    implements _$DireccionPacienteCopyWith<$Res> {
  __$DireccionPacienteCopyWithImpl(this._self, this._then);

  final _DireccionPaciente _self;
  final $Res Function(_DireccionPaciente) _then;

/// Create a copy of DireccionPaciente
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? alias = freezed,Object? linea1 = null,Object? referencia = freezed,Object? zona = freezed,Object? municipioId = freezed,Object? esPrincipal = null,}) {
  return _then(_DireccionPaciente(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,alias: freezed == alias ? _self.alias : alias // ignore: cast_nullable_to_non_nullable
as String?,linea1: null == linea1 ? _self.linea1 : linea1 // ignore: cast_nullable_to_non_nullable
as String,referencia: freezed == referencia ? _self.referencia : referencia // ignore: cast_nullable_to_non_nullable
as String?,zona: freezed == zona ? _self.zona : zona // ignore: cast_nullable_to_non_nullable
as int?,municipioId: freezed == municipioId ? _self.municipioId : municipioId // ignore: cast_nullable_to_non_nullable
as int?,esPrincipal: null == esPrincipal ? _self.esPrincipal : esPrincipal // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CitaResumenPaciente {

 int get id; String get inicio; String get estado; String get servicio; String get fisioterapeuta;
/// Create a copy of CitaResumenPaciente
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CitaResumenPacienteCopyWith<CitaResumenPaciente> get copyWith => _$CitaResumenPacienteCopyWithImpl<CitaResumenPaciente>(this as CitaResumenPaciente, _$identity);

  /// Serializes this CitaResumenPaciente to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CitaResumenPaciente;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CitaResumenPaciente&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.inicio, _this.inicio) || other.inicio == _this.inicio)&&(identical(other.estado, _this.estado) || other.estado == _this.estado)&&(identical(other.servicio, _this.servicio) || other.servicio == _this.servicio)&&(identical(other.fisioterapeuta, _this.fisioterapeuta) || other.fisioterapeuta == _this.fisioterapeuta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CitaResumenPaciente;
  return Object.hash(runtimeType,_this.id,_this.inicio,_this.estado,_this.servicio,_this.fisioterapeuta);
}

@override
String toString() {
  final _this = this as CitaResumenPaciente;
  return 'CitaResumenPaciente(id: ${_this.id}, inicio: ${_this.inicio}, estado: ${_this.estado}, servicio: ${_this.servicio}, fisioterapeuta: ${_this.fisioterapeuta})';
}


}

/// @nodoc
abstract mixin class $CitaResumenPacienteCopyWith<$Res>  {
  factory $CitaResumenPacienteCopyWith(CitaResumenPaciente value, $Res Function(CitaResumenPaciente) _then) = _$CitaResumenPacienteCopyWithImpl;
@useResult
$Res call({
 int id, String inicio, String estado, String servicio, String fisioterapeuta
});




}
/// @nodoc
class _$CitaResumenPacienteCopyWithImpl<$Res>
    implements $CitaResumenPacienteCopyWith<$Res> {
  _$CitaResumenPacienteCopyWithImpl(this._self, this._then);

  final CitaResumenPaciente _self;
  final $Res Function(CitaResumenPaciente) _then;

/// Create a copy of CitaResumenPaciente
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? inicio = null,Object? estado = null,Object? servicio = null,Object? fisioterapeuta = null,}) {
  return _then(CitaResumenPaciente(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,inicio: null == inicio ? _self.inicio : inicio // ignore: cast_nullable_to_non_nullable
as String,estado: null == estado ? _self.estado : estado // ignore: cast_nullable_to_non_nullable
as String,servicio: null == servicio ? _self.servicio : servicio // ignore: cast_nullable_to_non_nullable
as String,fisioterapeuta: null == fisioterapeuta ? _self.fisioterapeuta : fisioterapeuta // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CitaResumenPaciente].
extension CitaResumenPacientePatterns on CitaResumenPaciente {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CitaResumenPaciente value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CitaResumenPaciente() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CitaResumenPaciente value)  $default,){
final _that = this;
switch (_that) {
case _CitaResumenPaciente():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CitaResumenPaciente value)?  $default,){
final _that = this;
switch (_that) {
case _CitaResumenPaciente() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String inicio,  String estado,  String servicio,  String fisioterapeuta)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CitaResumenPaciente() when $default != null:
return $default(_that.id,_that.inicio,_that.estado,_that.servicio,_that.fisioterapeuta);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String inicio,  String estado,  String servicio,  String fisioterapeuta)  $default,) {final _that = this;
switch (_that) {
case _CitaResumenPaciente():
return $default(_that.id,_that.inicio,_that.estado,_that.servicio,_that.fisioterapeuta);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String inicio,  String estado,  String servicio,  String fisioterapeuta)?  $default,) {final _that = this;
switch (_that) {
case _CitaResumenPaciente() when $default != null:
return $default(_that.id,_that.inicio,_that.estado,_that.servicio,_that.fisioterapeuta);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CitaResumenPaciente implements CitaResumenPaciente {
  const _CitaResumenPaciente({required this.id, required this.inicio, required this.estado, required this.servicio, required this.fisioterapeuta});
  factory _CitaResumenPaciente.fromJson(Map<String, dynamic> json) => _$CitaResumenPacienteFromJson(json);

@override final  int id;
@override final  String inicio;
@override final  String estado;
@override final  String servicio;
@override final  String fisioterapeuta;

/// Create a copy of CitaResumenPaciente
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CitaResumenPacienteCopyWith<_CitaResumenPaciente> get copyWith => __$CitaResumenPacienteCopyWithImpl<_CitaResumenPaciente>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CitaResumenPacienteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CitaResumenPaciente&&(identical(other.id, id) || other.id == id)&&(identical(other.inicio, inicio) || other.inicio == inicio)&&(identical(other.estado, estado) || other.estado == estado)&&(identical(other.servicio, servicio) || other.servicio == servicio)&&(identical(other.fisioterapeuta, fisioterapeuta) || other.fisioterapeuta == fisioterapeuta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,inicio,estado,servicio,fisioterapeuta);
}

@override
String toString() {
    return 'CitaResumenPaciente(id: $id, inicio: $inicio, estado: $estado, servicio: $servicio, fisioterapeuta: $fisioterapeuta)';
}


}

/// @nodoc
abstract mixin class _$CitaResumenPacienteCopyWith<$Res> implements $CitaResumenPacienteCopyWith<$Res> {
  factory _$CitaResumenPacienteCopyWith(_CitaResumenPaciente value, $Res Function(_CitaResumenPaciente) _then) = __$CitaResumenPacienteCopyWithImpl;
@override @useResult
$Res call({
 int id, String inicio, String estado, String servicio, String fisioterapeuta
});




}
/// @nodoc
class __$CitaResumenPacienteCopyWithImpl<$Res>
    implements _$CitaResumenPacienteCopyWith<$Res> {
  __$CitaResumenPacienteCopyWithImpl(this._self, this._then);

  final _CitaResumenPaciente _self;
  final $Res Function(_CitaResumenPaciente) _then;

/// Create a copy of CitaResumenPaciente
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? inicio = null,Object? estado = null,Object? servicio = null,Object? fisioterapeuta = null,}) {
  return _then(_CitaResumenPaciente(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,inicio: null == inicio ? _self.inicio : inicio // ignore: cast_nullable_to_non_nullable
as String,estado: null == estado ? _self.estado : estado // ignore: cast_nullable_to_non_nullable
as String,servicio: null == servicio ? _self.servicio : servicio // ignore: cast_nullable_to_non_nullable
as String,fisioterapeuta: null == fisioterapeuta ? _self.fisioterapeuta : fisioterapeuta // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$Paciente {

 int get id; int get personaId; String get codigoExpediente; String get nombres; String get apellidos; String? get fechaNacimiento; String? get sexo; String? get tipoDocumento; String? get numeroDocumento; String? get origen; bool get activo; List<ContactoPersona> get contactos; int get noShows90d; bool get alertaInasistencia; String? get medicoReferente; String? get diagnosticoReferencia; String? get observaciones; List<CondicionPaciente> get condiciones; List<ContactoEmergencia> get contactosEmergencia; List<DireccionPaciente> get direcciones; List<CitaResumenPaciente> get citas;
/// Create a copy of Paciente
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PacienteCopyWith<Paciente> get copyWith => _$PacienteCopyWithImpl<Paciente>(this as Paciente, _$identity);

  /// Serializes this Paciente to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Paciente;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Paciente&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.personaId, _this.personaId) || other.personaId == _this.personaId)&&(identical(other.codigoExpediente, _this.codigoExpediente) || other.codigoExpediente == _this.codigoExpediente)&&(identical(other.nombres, _this.nombres) || other.nombres == _this.nombres)&&(identical(other.apellidos, _this.apellidos) || other.apellidos == _this.apellidos)&&(identical(other.fechaNacimiento, _this.fechaNacimiento) || other.fechaNacimiento == _this.fechaNacimiento)&&(identical(other.sexo, _this.sexo) || other.sexo == _this.sexo)&&(identical(other.tipoDocumento, _this.tipoDocumento) || other.tipoDocumento == _this.tipoDocumento)&&(identical(other.numeroDocumento, _this.numeroDocumento) || other.numeroDocumento == _this.numeroDocumento)&&(identical(other.origen, _this.origen) || other.origen == _this.origen)&&(identical(other.activo, _this.activo) || other.activo == _this.activo)&&const DeepCollectionEquality().equals(other.contactos, _this.contactos)&&(identical(other.noShows90d, _this.noShows90d) || other.noShows90d == _this.noShows90d)&&(identical(other.alertaInasistencia, _this.alertaInasistencia) || other.alertaInasistencia == _this.alertaInasistencia)&&(identical(other.medicoReferente, _this.medicoReferente) || other.medicoReferente == _this.medicoReferente)&&(identical(other.diagnosticoReferencia, _this.diagnosticoReferencia) || other.diagnosticoReferencia == _this.diagnosticoReferencia)&&(identical(other.observaciones, _this.observaciones) || other.observaciones == _this.observaciones)&&const DeepCollectionEquality().equals(other.condiciones, _this.condiciones)&&const DeepCollectionEquality().equals(other.contactosEmergencia, _this.contactosEmergencia)&&const DeepCollectionEquality().equals(other.direcciones, _this.direcciones)&&const DeepCollectionEquality().equals(other.citas, _this.citas));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Paciente;
  return Object.hashAll([runtimeType,_this.id,_this.personaId,_this.codigoExpediente,_this.nombres,_this.apellidos,_this.fechaNacimiento,_this.sexo,_this.tipoDocumento,_this.numeroDocumento,_this.origen,_this.activo,const DeepCollectionEquality().hash(_this.contactos),_this.noShows90d,_this.alertaInasistencia,_this.medicoReferente,_this.diagnosticoReferencia,_this.observaciones,const DeepCollectionEquality().hash(_this.condiciones),const DeepCollectionEquality().hash(_this.contactosEmergencia),const DeepCollectionEquality().hash(_this.direcciones),const DeepCollectionEquality().hash(_this.citas)]);
}

@override
String toString() {
  final _this = this as Paciente;
  return 'Paciente(id: ${_this.id}, personaId: ${_this.personaId}, codigoExpediente: ${_this.codigoExpediente}, nombres: ${_this.nombres}, apellidos: ${_this.apellidos}, fechaNacimiento: ${_this.fechaNacimiento}, sexo: ${_this.sexo}, tipoDocumento: ${_this.tipoDocumento}, numeroDocumento: ${_this.numeroDocumento}, origen: ${_this.origen}, activo: ${_this.activo}, contactos: ${_this.contactos}, noShows90d: ${_this.noShows90d}, alertaInasistencia: ${_this.alertaInasistencia}, medicoReferente: ${_this.medicoReferente}, diagnosticoReferencia: ${_this.diagnosticoReferencia}, observaciones: ${_this.observaciones}, condiciones: ${_this.condiciones}, contactosEmergencia: ${_this.contactosEmergencia}, direcciones: ${_this.direcciones}, citas: ${_this.citas})';
}


}

/// @nodoc
abstract mixin class $PacienteCopyWith<$Res>  {
  factory $PacienteCopyWith(Paciente value, $Res Function(Paciente) _then) = _$PacienteCopyWithImpl;
@useResult
$Res call({
 int id, int personaId, String codigoExpediente, String nombres, String apellidos, String? fechaNacimiento, String? sexo, String? tipoDocumento, String? numeroDocumento, String? origen, bool activo, List<ContactoPersona> contactos, int noShows90d, bool alertaInasistencia, String? medicoReferente, String? diagnosticoReferencia, String? observaciones, List<CondicionPaciente> condiciones, List<ContactoEmergencia> contactosEmergencia, List<DireccionPaciente> direcciones, List<CitaResumenPaciente> citas
});




}
/// @nodoc
class _$PacienteCopyWithImpl<$Res>
    implements $PacienteCopyWith<$Res> {
  _$PacienteCopyWithImpl(this._self, this._then);

  final Paciente _self;
  final $Res Function(Paciente) _then;

/// Create a copy of Paciente
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? personaId = null,Object? codigoExpediente = null,Object? nombres = null,Object? apellidos = null,Object? fechaNacimiento = freezed,Object? sexo = freezed,Object? tipoDocumento = freezed,Object? numeroDocumento = freezed,Object? origen = freezed,Object? activo = null,Object? contactos = null,Object? noShows90d = null,Object? alertaInasistencia = null,Object? medicoReferente = freezed,Object? diagnosticoReferencia = freezed,Object? observaciones = freezed,Object? condiciones = null,Object? contactosEmergencia = null,Object? direcciones = null,Object? citas = null,}) {
  return _then(Paciente(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,personaId: null == personaId ? _self.personaId : personaId // ignore: cast_nullable_to_non_nullable
as int,codigoExpediente: null == codigoExpediente ? _self.codigoExpediente : codigoExpediente // ignore: cast_nullable_to_non_nullable
as String,nombres: null == nombres ? _self.nombres : nombres // ignore: cast_nullable_to_non_nullable
as String,apellidos: null == apellidos ? _self.apellidos : apellidos // ignore: cast_nullable_to_non_nullable
as String,fechaNacimiento: freezed == fechaNacimiento ? _self.fechaNacimiento : fechaNacimiento // ignore: cast_nullable_to_non_nullable
as String?,sexo: freezed == sexo ? _self.sexo : sexo // ignore: cast_nullable_to_non_nullable
as String?,tipoDocumento: freezed == tipoDocumento ? _self.tipoDocumento : tipoDocumento // ignore: cast_nullable_to_non_nullable
as String?,numeroDocumento: freezed == numeroDocumento ? _self.numeroDocumento : numeroDocumento // ignore: cast_nullable_to_non_nullable
as String?,origen: freezed == origen ? _self.origen : origen // ignore: cast_nullable_to_non_nullable
as String?,activo: null == activo ? _self.activo : activo // ignore: cast_nullable_to_non_nullable
as bool,contactos: null == contactos ? _self.contactos : contactos // ignore: cast_nullable_to_non_nullable
as List<ContactoPersona>,noShows90d: null == noShows90d ? _self.noShows90d : noShows90d // ignore: cast_nullable_to_non_nullable
as int,alertaInasistencia: null == alertaInasistencia ? _self.alertaInasistencia : alertaInasistencia // ignore: cast_nullable_to_non_nullable
as bool,medicoReferente: freezed == medicoReferente ? _self.medicoReferente : medicoReferente // ignore: cast_nullable_to_non_nullable
as String?,diagnosticoReferencia: freezed == diagnosticoReferencia ? _self.diagnosticoReferencia : diagnosticoReferencia // ignore: cast_nullable_to_non_nullable
as String?,observaciones: freezed == observaciones ? _self.observaciones : observaciones // ignore: cast_nullable_to_non_nullable
as String?,condiciones: null == condiciones ? _self.condiciones : condiciones // ignore: cast_nullable_to_non_nullable
as List<CondicionPaciente>,contactosEmergencia: null == contactosEmergencia ? _self.contactosEmergencia : contactosEmergencia // ignore: cast_nullable_to_non_nullable
as List<ContactoEmergencia>,direcciones: null == direcciones ? _self.direcciones : direcciones // ignore: cast_nullable_to_non_nullable
as List<DireccionPaciente>,citas: null == citas ? _self.citas : citas // ignore: cast_nullable_to_non_nullable
as List<CitaResumenPaciente>,
  ));
}

}


/// Adds pattern-matching-related methods to [Paciente].
extension PacientePatterns on Paciente {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Paciente value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Paciente() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Paciente value)  $default,){
final _that = this;
switch (_that) {
case _Paciente():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Paciente value)?  $default,){
final _that = this;
switch (_that) {
case _Paciente() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int personaId,  String codigoExpediente,  String nombres,  String apellidos,  String? fechaNacimiento,  String? sexo,  String? tipoDocumento,  String? numeroDocumento,  String? origen,  bool activo,  List<ContactoPersona> contactos,  int noShows90d,  bool alertaInasistencia,  String? medicoReferente,  String? diagnosticoReferencia,  String? observaciones,  List<CondicionPaciente> condiciones,  List<ContactoEmergencia> contactosEmergencia,  List<DireccionPaciente> direcciones,  List<CitaResumenPaciente> citas)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Paciente() when $default != null:
return $default(_that.id,_that.personaId,_that.codigoExpediente,_that.nombres,_that.apellidos,_that.fechaNacimiento,_that.sexo,_that.tipoDocumento,_that.numeroDocumento,_that.origen,_that.activo,_that.contactos,_that.noShows90d,_that.alertaInasistencia,_that.medicoReferente,_that.diagnosticoReferencia,_that.observaciones,_that.condiciones,_that.contactosEmergencia,_that.direcciones,_that.citas);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int personaId,  String codigoExpediente,  String nombres,  String apellidos,  String? fechaNacimiento,  String? sexo,  String? tipoDocumento,  String? numeroDocumento,  String? origen,  bool activo,  List<ContactoPersona> contactos,  int noShows90d,  bool alertaInasistencia,  String? medicoReferente,  String? diagnosticoReferencia,  String? observaciones,  List<CondicionPaciente> condiciones,  List<ContactoEmergencia> contactosEmergencia,  List<DireccionPaciente> direcciones,  List<CitaResumenPaciente> citas)  $default,) {final _that = this;
switch (_that) {
case _Paciente():
return $default(_that.id,_that.personaId,_that.codigoExpediente,_that.nombres,_that.apellidos,_that.fechaNacimiento,_that.sexo,_that.tipoDocumento,_that.numeroDocumento,_that.origen,_that.activo,_that.contactos,_that.noShows90d,_that.alertaInasistencia,_that.medicoReferente,_that.diagnosticoReferencia,_that.observaciones,_that.condiciones,_that.contactosEmergencia,_that.direcciones,_that.citas);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int personaId,  String codigoExpediente,  String nombres,  String apellidos,  String? fechaNacimiento,  String? sexo,  String? tipoDocumento,  String? numeroDocumento,  String? origen,  bool activo,  List<ContactoPersona> contactos,  int noShows90d,  bool alertaInasistencia,  String? medicoReferente,  String? diagnosticoReferencia,  String? observaciones,  List<CondicionPaciente> condiciones,  List<ContactoEmergencia> contactosEmergencia,  List<DireccionPaciente> direcciones,  List<CitaResumenPaciente> citas)?  $default,) {final _that = this;
switch (_that) {
case _Paciente() when $default != null:
return $default(_that.id,_that.personaId,_that.codigoExpediente,_that.nombres,_that.apellidos,_that.fechaNacimiento,_that.sexo,_that.tipoDocumento,_that.numeroDocumento,_that.origen,_that.activo,_that.contactos,_that.noShows90d,_that.alertaInasistencia,_that.medicoReferente,_that.diagnosticoReferencia,_that.observaciones,_that.condiciones,_that.contactosEmergencia,_that.direcciones,_that.citas);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Paciente extends Paciente {
  const _Paciente({required this.id, required this.personaId, required this.codigoExpediente, required this.nombres, required this.apellidos, this.fechaNacimiento, this.sexo, this.tipoDocumento, this.numeroDocumento, this.origen, this.activo = true,  List<ContactoPersona> contactos = const <ContactoPersona>[], this.noShows90d = 0, this.alertaInasistencia = false, this.medicoReferente, this.diagnosticoReferencia, this.observaciones,  List<CondicionPaciente> condiciones = const <CondicionPaciente>[],  List<ContactoEmergencia> contactosEmergencia = const <ContactoEmergencia>[],  List<DireccionPaciente> direcciones = const <DireccionPaciente>[],  List<CitaResumenPaciente> citas = const <CitaResumenPaciente>[]}): _contactos = contactos,_condiciones = condiciones,_contactosEmergencia = contactosEmergencia,_direcciones = direcciones,_citas = citas,super._();
  factory _Paciente.fromJson(Map<String, dynamic> json) => _$PacienteFromJson(json);

@override final  int id;
@override final  int personaId;
@override final  String codigoExpediente;
@override final  String nombres;
@override final  String apellidos;
@override final  String? fechaNacimiento;
@override final  String? sexo;
@override final  String? tipoDocumento;
@override final  String? numeroDocumento;
@override final  String? origen;
@override@JsonKey() final  bool activo;
 final  List<ContactoPersona> _contactos;
@override@JsonKey() List<ContactoPersona> get contactos {
  if (_contactos is EqualUnmodifiableListView) return _contactos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_contactos);
}

@override@JsonKey() final  int noShows90d;
@override@JsonKey() final  bool alertaInasistencia;
@override final  String? medicoReferente;
@override final  String? diagnosticoReferencia;
@override final  String? observaciones;
 final  List<CondicionPaciente> _condiciones;
@override@JsonKey() List<CondicionPaciente> get condiciones {
  if (_condiciones is EqualUnmodifiableListView) return _condiciones;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_condiciones);
}

 final  List<ContactoEmergencia> _contactosEmergencia;
@override@JsonKey() List<ContactoEmergencia> get contactosEmergencia {
  if (_contactosEmergencia is EqualUnmodifiableListView) return _contactosEmergencia;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_contactosEmergencia);
}

 final  List<DireccionPaciente> _direcciones;
@override@JsonKey() List<DireccionPaciente> get direcciones {
  if (_direcciones is EqualUnmodifiableListView) return _direcciones;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_direcciones);
}

 final  List<CitaResumenPaciente> _citas;
@override@JsonKey() List<CitaResumenPaciente> get citas {
  if (_citas is EqualUnmodifiableListView) return _citas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_citas);
}


/// Create a copy of Paciente
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PacienteCopyWith<_Paciente> get copyWith => __$PacienteCopyWithImpl<_Paciente>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PacienteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Paciente&&(identical(other.id, id) || other.id == id)&&(identical(other.personaId, personaId) || other.personaId == personaId)&&(identical(other.codigoExpediente, codigoExpediente) || other.codigoExpediente == codigoExpediente)&&(identical(other.nombres, nombres) || other.nombres == nombres)&&(identical(other.apellidos, apellidos) || other.apellidos == apellidos)&&(identical(other.fechaNacimiento, fechaNacimiento) || other.fechaNacimiento == fechaNacimiento)&&(identical(other.sexo, sexo) || other.sexo == sexo)&&(identical(other.tipoDocumento, tipoDocumento) || other.tipoDocumento == tipoDocumento)&&(identical(other.numeroDocumento, numeroDocumento) || other.numeroDocumento == numeroDocumento)&&(identical(other.origen, origen) || other.origen == origen)&&(identical(other.activo, activo) || other.activo == activo)&&const DeepCollectionEquality().equals(other.contactos, _contactos)&&(identical(other.noShows90d, noShows90d) || other.noShows90d == noShows90d)&&(identical(other.alertaInasistencia, alertaInasistencia) || other.alertaInasistencia == alertaInasistencia)&&(identical(other.medicoReferente, medicoReferente) || other.medicoReferente == medicoReferente)&&(identical(other.diagnosticoReferencia, diagnosticoReferencia) || other.diagnosticoReferencia == diagnosticoReferencia)&&(identical(other.observaciones, observaciones) || other.observaciones == observaciones)&&const DeepCollectionEquality().equals(other.condiciones, _condiciones)&&const DeepCollectionEquality().equals(other.contactosEmergencia, _contactosEmergencia)&&const DeepCollectionEquality().equals(other.direcciones, _direcciones)&&const DeepCollectionEquality().equals(other.citas, _citas));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,personaId,codigoExpediente,nombres,apellidos,fechaNacimiento,sexo,tipoDocumento,numeroDocumento,origen,activo,const DeepCollectionEquality().hash(_contactos),noShows90d,alertaInasistencia,medicoReferente,diagnosticoReferencia,observaciones,const DeepCollectionEquality().hash(_condiciones),const DeepCollectionEquality().hash(_contactosEmergencia),const DeepCollectionEquality().hash(_direcciones),const DeepCollectionEquality().hash(_citas)]);
}

@override
String toString() {
    return 'Paciente(id: $id, personaId: $personaId, codigoExpediente: $codigoExpediente, nombres: $nombres, apellidos: $apellidos, fechaNacimiento: $fechaNacimiento, sexo: $sexo, tipoDocumento: $tipoDocumento, numeroDocumento: $numeroDocumento, origen: $origen, activo: $activo, contactos: $contactos, noShows90d: $noShows90d, alertaInasistencia: $alertaInasistencia, medicoReferente: $medicoReferente, diagnosticoReferencia: $diagnosticoReferencia, observaciones: $observaciones, condiciones: $condiciones, contactosEmergencia: $contactosEmergencia, direcciones: $direcciones, citas: $citas)';
}


}

/// @nodoc
abstract mixin class _$PacienteCopyWith<$Res> implements $PacienteCopyWith<$Res> {
  factory _$PacienteCopyWith(_Paciente value, $Res Function(_Paciente) _then) = __$PacienteCopyWithImpl;
@override @useResult
$Res call({
 int id, int personaId, String codigoExpediente, String nombres, String apellidos, String? fechaNacimiento, String? sexo, String? tipoDocumento, String? numeroDocumento, String? origen, bool activo, List<ContactoPersona> contactos, int noShows90d, bool alertaInasistencia, String? medicoReferente, String? diagnosticoReferencia, String? observaciones, List<CondicionPaciente> condiciones, List<ContactoEmergencia> contactosEmergencia, List<DireccionPaciente> direcciones, List<CitaResumenPaciente> citas
});




}
/// @nodoc
class __$PacienteCopyWithImpl<$Res>
    implements _$PacienteCopyWith<$Res> {
  __$PacienteCopyWithImpl(this._self, this._then);

  final _Paciente _self;
  final $Res Function(_Paciente) _then;

/// Create a copy of Paciente
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? personaId = null,Object? codigoExpediente = null,Object? nombres = null,Object? apellidos = null,Object? fechaNacimiento = freezed,Object? sexo = freezed,Object? tipoDocumento = freezed,Object? numeroDocumento = freezed,Object? origen = freezed,Object? activo = null,Object? contactos = null,Object? noShows90d = null,Object? alertaInasistencia = null,Object? medicoReferente = freezed,Object? diagnosticoReferencia = freezed,Object? observaciones = freezed,Object? condiciones = null,Object? contactosEmergencia = null,Object? direcciones = null,Object? citas = null,}) {
  return _then(_Paciente(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,personaId: null == personaId ? _self.personaId : personaId // ignore: cast_nullable_to_non_nullable
as int,codigoExpediente: null == codigoExpediente ? _self.codigoExpediente : codigoExpediente // ignore: cast_nullable_to_non_nullable
as String,nombres: null == nombres ? _self.nombres : nombres // ignore: cast_nullable_to_non_nullable
as String,apellidos: null == apellidos ? _self.apellidos : apellidos // ignore: cast_nullable_to_non_nullable
as String,fechaNacimiento: freezed == fechaNacimiento ? _self.fechaNacimiento : fechaNacimiento // ignore: cast_nullable_to_non_nullable
as String?,sexo: freezed == sexo ? _self.sexo : sexo // ignore: cast_nullable_to_non_nullable
as String?,tipoDocumento: freezed == tipoDocumento ? _self.tipoDocumento : tipoDocumento // ignore: cast_nullable_to_non_nullable
as String?,numeroDocumento: freezed == numeroDocumento ? _self.numeroDocumento : numeroDocumento // ignore: cast_nullable_to_non_nullable
as String?,origen: freezed == origen ? _self.origen : origen // ignore: cast_nullable_to_non_nullable
as String?,activo: null == activo ? _self.activo : activo // ignore: cast_nullable_to_non_nullable
as bool,contactos: null == contactos ? _self._contactos : contactos // ignore: cast_nullable_to_non_nullable
as List<ContactoPersona>,noShows90d: null == noShows90d ? _self.noShows90d : noShows90d // ignore: cast_nullable_to_non_nullable
as int,alertaInasistencia: null == alertaInasistencia ? _self.alertaInasistencia : alertaInasistencia // ignore: cast_nullable_to_non_nullable
as bool,medicoReferente: freezed == medicoReferente ? _self.medicoReferente : medicoReferente // ignore: cast_nullable_to_non_nullable
as String?,diagnosticoReferencia: freezed == diagnosticoReferencia ? _self.diagnosticoReferencia : diagnosticoReferencia // ignore: cast_nullable_to_non_nullable
as String?,observaciones: freezed == observaciones ? _self.observaciones : observaciones // ignore: cast_nullable_to_non_nullable
as String?,condiciones: null == condiciones ? _self._condiciones : condiciones // ignore: cast_nullable_to_non_nullable
as List<CondicionPaciente>,contactosEmergencia: null == contactosEmergencia ? _self._contactosEmergencia : contactosEmergencia // ignore: cast_nullable_to_non_nullable
as List<ContactoEmergencia>,direcciones: null == direcciones ? _self._direcciones : direcciones // ignore: cast_nullable_to_non_nullable
as List<DireccionPaciente>,citas: null == citas ? _self._citas : citas // ignore: cast_nullable_to_non_nullable
as List<CitaResumenPaciente>,
  ));
}


}

// dart format on
