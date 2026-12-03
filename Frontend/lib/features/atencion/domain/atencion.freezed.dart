// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'atencion.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AdendumItem {

 String get texto; int get autorId; String get fecha;
/// Create a copy of AdendumItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdendumItemCopyWith<AdendumItem> get copyWith => _$AdendumItemCopyWithImpl<AdendumItem>(this as AdendumItem, _$identity);

  /// Serializes this AdendumItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AdendumItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdendumItem&&(identical(other.texto, _this.texto) || other.texto == _this.texto)&&(identical(other.autorId, _this.autorId) || other.autorId == _this.autorId)&&(identical(other.fecha, _this.fecha) || other.fecha == _this.fecha));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AdendumItem;
  return Object.hash(runtimeType,_this.texto,_this.autorId,_this.fecha);
}

@override
String toString() {
  final _this = this as AdendumItem;
  return 'AdendumItem(texto: ${_this.texto}, autorId: ${_this.autorId}, fecha: ${_this.fecha})';
}


}

/// @nodoc
abstract mixin class $AdendumItemCopyWith<$Res>  {
  factory $AdendumItemCopyWith(AdendumItem value, $Res Function(AdendumItem) _then) = _$AdendumItemCopyWithImpl;
@useResult
$Res call({
 String texto, int autorId, String fecha
});




}
/// @nodoc
class _$AdendumItemCopyWithImpl<$Res>
    implements $AdendumItemCopyWith<$Res> {
  _$AdendumItemCopyWithImpl(this._self, this._then);

  final AdendumItem _self;
  final $Res Function(AdendumItem) _then;

/// Create a copy of AdendumItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? texto = null,Object? autorId = null,Object? fecha = null,}) {
  return _then(AdendumItem(
texto: null == texto ? _self.texto : texto // ignore: cast_nullable_to_non_nullable
as String,autorId: null == autorId ? _self.autorId : autorId // ignore: cast_nullable_to_non_nullable
as int,fecha: null == fecha ? _self.fecha : fecha // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AdendumItem].
extension AdendumItemPatterns on AdendumItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdendumItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdendumItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdendumItem value)  $default,){
final _that = this;
switch (_that) {
case _AdendumItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdendumItem value)?  $default,){
final _that = this;
switch (_that) {
case _AdendumItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String texto,  int autorId,  String fecha)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdendumItem() when $default != null:
return $default(_that.texto,_that.autorId,_that.fecha);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String texto,  int autorId,  String fecha)  $default,) {final _that = this;
switch (_that) {
case _AdendumItem():
return $default(_that.texto,_that.autorId,_that.fecha);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String texto,  int autorId,  String fecha)?  $default,) {final _that = this;
switch (_that) {
case _AdendumItem() when $default != null:
return $default(_that.texto,_that.autorId,_that.fecha);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdendumItem implements AdendumItem {
  const _AdendumItem({required this.texto, required this.autorId, required this.fecha});
  factory _AdendumItem.fromJson(Map<String, dynamic> json) => _$AdendumItemFromJson(json);

@override final  String texto;
@override final  int autorId;
@override final  String fecha;

/// Create a copy of AdendumItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdendumItemCopyWith<_AdendumItem> get copyWith => __$AdendumItemCopyWithImpl<_AdendumItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdendumItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdendumItem&&(identical(other.texto, texto) || other.texto == texto)&&(identical(other.autorId, autorId) || other.autorId == autorId)&&(identical(other.fecha, fecha) || other.fecha == fecha));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,texto,autorId,fecha);
}

@override
String toString() {
    return 'AdendumItem(texto: $texto, autorId: $autorId, fecha: $fecha)';
}


}

/// @nodoc
abstract mixin class _$AdendumItemCopyWith<$Res> implements $AdendumItemCopyWith<$Res> {
  factory _$AdendumItemCopyWith(_AdendumItem value, $Res Function(_AdendumItem) _then) = __$AdendumItemCopyWithImpl;
@override @useResult
$Res call({
 String texto, int autorId, String fecha
});




}
/// @nodoc
class __$AdendumItemCopyWithImpl<$Res>
    implements _$AdendumItemCopyWith<$Res> {
  __$AdendumItemCopyWithImpl(this._self, this._then);

  final _AdendumItem _self;
  final $Res Function(_AdendumItem) _then;

/// Create a copy of AdendumItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? texto = null,Object? autorId = null,Object? fecha = null,}) {
  return _then(_AdendumItem(
texto: null == texto ? _self.texto : texto // ignore: cast_nullable_to_non_nullable
as String,autorId: null == autorId ? _self.autorId : autorId // ignore: cast_nullable_to_non_nullable
as int,fecha: null == fecha ? _self.fecha : fecha // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$NotaEvolucion {

 int get id; int get citaId; int? get evaInicial; int? get evaFinal; String? get observaciones; String? get indicaciones; List<String> get tecnicas; List<AdendumItem> get adendums; String? get creadaEn;
/// Create a copy of NotaEvolucion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotaEvolucionCopyWith<NotaEvolucion> get copyWith => _$NotaEvolucionCopyWithImpl<NotaEvolucion>(this as NotaEvolucion, _$identity);

  /// Serializes this NotaEvolucion to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NotaEvolucion;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotaEvolucion&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.citaId, _this.citaId) || other.citaId == _this.citaId)&&(identical(other.evaInicial, _this.evaInicial) || other.evaInicial == _this.evaInicial)&&(identical(other.evaFinal, _this.evaFinal) || other.evaFinal == _this.evaFinal)&&(identical(other.observaciones, _this.observaciones) || other.observaciones == _this.observaciones)&&(identical(other.indicaciones, _this.indicaciones) || other.indicaciones == _this.indicaciones)&&const DeepCollectionEquality().equals(other.tecnicas, _this.tecnicas)&&const DeepCollectionEquality().equals(other.adendums, _this.adendums)&&(identical(other.creadaEn, _this.creadaEn) || other.creadaEn == _this.creadaEn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotaEvolucion;
  return Object.hash(runtimeType,_this.id,_this.citaId,_this.evaInicial,_this.evaFinal,_this.observaciones,_this.indicaciones,const DeepCollectionEquality().hash(_this.tecnicas),const DeepCollectionEquality().hash(_this.adendums),_this.creadaEn);
}

@override
String toString() {
  final _this = this as NotaEvolucion;
  return 'NotaEvolucion(id: ${_this.id}, citaId: ${_this.citaId}, evaInicial: ${_this.evaInicial}, evaFinal: ${_this.evaFinal}, observaciones: ${_this.observaciones}, indicaciones: ${_this.indicaciones}, tecnicas: ${_this.tecnicas}, adendums: ${_this.adendums}, creadaEn: ${_this.creadaEn})';
}


}

/// @nodoc
abstract mixin class $NotaEvolucionCopyWith<$Res>  {
  factory $NotaEvolucionCopyWith(NotaEvolucion value, $Res Function(NotaEvolucion) _then) = _$NotaEvolucionCopyWithImpl;
@useResult
$Res call({
 int id, int citaId, int? evaInicial, int? evaFinal, String? observaciones, String? indicaciones, List<String> tecnicas, List<AdendumItem> adendums, String? creadaEn
});




}
/// @nodoc
class _$NotaEvolucionCopyWithImpl<$Res>
    implements $NotaEvolucionCopyWith<$Res> {
  _$NotaEvolucionCopyWithImpl(this._self, this._then);

  final NotaEvolucion _self;
  final $Res Function(NotaEvolucion) _then;

/// Create a copy of NotaEvolucion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? citaId = null,Object? evaInicial = freezed,Object? evaFinal = freezed,Object? observaciones = freezed,Object? indicaciones = freezed,Object? tecnicas = null,Object? adendums = null,Object? creadaEn = freezed,}) {
  return _then(NotaEvolucion(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,citaId: null == citaId ? _self.citaId : citaId // ignore: cast_nullable_to_non_nullable
as int,evaInicial: freezed == evaInicial ? _self.evaInicial : evaInicial // ignore: cast_nullable_to_non_nullable
as int?,evaFinal: freezed == evaFinal ? _self.evaFinal : evaFinal // ignore: cast_nullable_to_non_nullable
as int?,observaciones: freezed == observaciones ? _self.observaciones : observaciones // ignore: cast_nullable_to_non_nullable
as String?,indicaciones: freezed == indicaciones ? _self.indicaciones : indicaciones // ignore: cast_nullable_to_non_nullable
as String?,tecnicas: null == tecnicas ? _self.tecnicas : tecnicas // ignore: cast_nullable_to_non_nullable
as List<String>,adendums: null == adendums ? _self.adendums : adendums // ignore: cast_nullable_to_non_nullable
as List<AdendumItem>,creadaEn: freezed == creadaEn ? _self.creadaEn : creadaEn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NotaEvolucion].
extension NotaEvolucionPatterns on NotaEvolucion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotaEvolucion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotaEvolucion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotaEvolucion value)  $default,){
final _that = this;
switch (_that) {
case _NotaEvolucion():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotaEvolucion value)?  $default,){
final _that = this;
switch (_that) {
case _NotaEvolucion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int citaId,  int? evaInicial,  int? evaFinal,  String? observaciones,  String? indicaciones,  List<String> tecnicas,  List<AdendumItem> adendums,  String? creadaEn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotaEvolucion() when $default != null:
return $default(_that.id,_that.citaId,_that.evaInicial,_that.evaFinal,_that.observaciones,_that.indicaciones,_that.tecnicas,_that.adendums,_that.creadaEn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int citaId,  int? evaInicial,  int? evaFinal,  String? observaciones,  String? indicaciones,  List<String> tecnicas,  List<AdendumItem> adendums,  String? creadaEn)  $default,) {final _that = this;
switch (_that) {
case _NotaEvolucion():
return $default(_that.id,_that.citaId,_that.evaInicial,_that.evaFinal,_that.observaciones,_that.indicaciones,_that.tecnicas,_that.adendums,_that.creadaEn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int citaId,  int? evaInicial,  int? evaFinal,  String? observaciones,  String? indicaciones,  List<String> tecnicas,  List<AdendumItem> adendums,  String? creadaEn)?  $default,) {final _that = this;
switch (_that) {
case _NotaEvolucion() when $default != null:
return $default(_that.id,_that.citaId,_that.evaInicial,_that.evaFinal,_that.observaciones,_that.indicaciones,_that.tecnicas,_that.adendums,_that.creadaEn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotaEvolucion implements NotaEvolucion {
  const _NotaEvolucion({required this.id, required this.citaId, this.evaInicial, this.evaFinal, this.observaciones, this.indicaciones,  List<String> tecnicas = const <String>[],  List<AdendumItem> adendums = const <AdendumItem>[], this.creadaEn}): _tecnicas = tecnicas,_adendums = adendums;
  factory _NotaEvolucion.fromJson(Map<String, dynamic> json) => _$NotaEvolucionFromJson(json);

@override final  int id;
@override final  int citaId;
@override final  int? evaInicial;
@override final  int? evaFinal;
@override final  String? observaciones;
@override final  String? indicaciones;
 final  List<String> _tecnicas;
@override@JsonKey() List<String> get tecnicas {
  if (_tecnicas is EqualUnmodifiableListView) return _tecnicas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tecnicas);
}

 final  List<AdendumItem> _adendums;
@override@JsonKey() List<AdendumItem> get adendums {
  if (_adendums is EqualUnmodifiableListView) return _adendums;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_adendums);
}

@override final  String? creadaEn;

/// Create a copy of NotaEvolucion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotaEvolucionCopyWith<_NotaEvolucion> get copyWith => __$NotaEvolucionCopyWithImpl<_NotaEvolucion>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotaEvolucionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotaEvolucion&&(identical(other.id, id) || other.id == id)&&(identical(other.citaId, citaId) || other.citaId == citaId)&&(identical(other.evaInicial, evaInicial) || other.evaInicial == evaInicial)&&(identical(other.evaFinal, evaFinal) || other.evaFinal == evaFinal)&&(identical(other.observaciones, observaciones) || other.observaciones == observaciones)&&(identical(other.indicaciones, indicaciones) || other.indicaciones == indicaciones)&&const DeepCollectionEquality().equals(other.tecnicas, _tecnicas)&&const DeepCollectionEquality().equals(other.adendums, _adendums)&&(identical(other.creadaEn, creadaEn) || other.creadaEn == creadaEn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,citaId,evaInicial,evaFinal,observaciones,indicaciones,const DeepCollectionEquality().hash(_tecnicas),const DeepCollectionEquality().hash(_adendums),creadaEn);
}

@override
String toString() {
    return 'NotaEvolucion(id: $id, citaId: $citaId, evaInicial: $evaInicial, evaFinal: $evaFinal, observaciones: $observaciones, indicaciones: $indicaciones, tecnicas: $tecnicas, adendums: $adendums, creadaEn: $creadaEn)';
}


}

/// @nodoc
abstract mixin class _$NotaEvolucionCopyWith<$Res> implements $NotaEvolucionCopyWith<$Res> {
  factory _$NotaEvolucionCopyWith(_NotaEvolucion value, $Res Function(_NotaEvolucion) _then) = __$NotaEvolucionCopyWithImpl;
@override @useResult
$Res call({
 int id, int citaId, int? evaInicial, int? evaFinal, String? observaciones, String? indicaciones, List<String> tecnicas, List<AdendumItem> adendums, String? creadaEn
});




}
/// @nodoc
class __$NotaEvolucionCopyWithImpl<$Res>
    implements _$NotaEvolucionCopyWith<$Res> {
  __$NotaEvolucionCopyWithImpl(this._self, this._then);

  final _NotaEvolucion _self;
  final $Res Function(_NotaEvolucion) _then;

/// Create a copy of NotaEvolucion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? citaId = null,Object? evaInicial = freezed,Object? evaFinal = freezed,Object? observaciones = freezed,Object? indicaciones = freezed,Object? tecnicas = null,Object? adendums = null,Object? creadaEn = freezed,}) {
  return _then(_NotaEvolucion(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,citaId: null == citaId ? _self.citaId : citaId // ignore: cast_nullable_to_non_nullable
as int,evaInicial: freezed == evaInicial ? _self.evaInicial : evaInicial // ignore: cast_nullable_to_non_nullable
as int?,evaFinal: freezed == evaFinal ? _self.evaFinal : evaFinal // ignore: cast_nullable_to_non_nullable
as int?,observaciones: freezed == observaciones ? _self.observaciones : observaciones // ignore: cast_nullable_to_non_nullable
as String?,indicaciones: freezed == indicaciones ? _self.indicaciones : indicaciones // ignore: cast_nullable_to_non_nullable
as String?,tecnicas: null == tecnicas ? _self._tecnicas : tecnicas // ignore: cast_nullable_to_non_nullable
as List<String>,adendums: null == adendums ? _self._adendums : adendums // ignore: cast_nullable_to_non_nullable
as List<AdendumItem>,creadaEn: freezed == creadaEn ? _self.creadaEn : creadaEn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$EvolucionEvaPunto {

 int get citaId; String get fecha; int? get evaInicial; int? get evaFinal;
/// Create a copy of EvolucionEvaPunto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvolucionEvaPuntoCopyWith<EvolucionEvaPunto> get copyWith => _$EvolucionEvaPuntoCopyWithImpl<EvolucionEvaPunto>(this as EvolucionEvaPunto, _$identity);

  /// Serializes this EvolucionEvaPunto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EvolucionEvaPunto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvolucionEvaPunto&&(identical(other.citaId, _this.citaId) || other.citaId == _this.citaId)&&(identical(other.fecha, _this.fecha) || other.fecha == _this.fecha)&&(identical(other.evaInicial, _this.evaInicial) || other.evaInicial == _this.evaInicial)&&(identical(other.evaFinal, _this.evaFinal) || other.evaFinal == _this.evaFinal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EvolucionEvaPunto;
  return Object.hash(runtimeType,_this.citaId,_this.fecha,_this.evaInicial,_this.evaFinal);
}

@override
String toString() {
  final _this = this as EvolucionEvaPunto;
  return 'EvolucionEvaPunto(citaId: ${_this.citaId}, fecha: ${_this.fecha}, evaInicial: ${_this.evaInicial}, evaFinal: ${_this.evaFinal})';
}


}

/// @nodoc
abstract mixin class $EvolucionEvaPuntoCopyWith<$Res>  {
  factory $EvolucionEvaPuntoCopyWith(EvolucionEvaPunto value, $Res Function(EvolucionEvaPunto) _then) = _$EvolucionEvaPuntoCopyWithImpl;
@useResult
$Res call({
 int citaId, String fecha, int? evaInicial, int? evaFinal
});




}
/// @nodoc
class _$EvolucionEvaPuntoCopyWithImpl<$Res>
    implements $EvolucionEvaPuntoCopyWith<$Res> {
  _$EvolucionEvaPuntoCopyWithImpl(this._self, this._then);

  final EvolucionEvaPunto _self;
  final $Res Function(EvolucionEvaPunto) _then;

/// Create a copy of EvolucionEvaPunto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? citaId = null,Object? fecha = null,Object? evaInicial = freezed,Object? evaFinal = freezed,}) {
  return _then(EvolucionEvaPunto(
citaId: null == citaId ? _self.citaId : citaId // ignore: cast_nullable_to_non_nullable
as int,fecha: null == fecha ? _self.fecha : fecha // ignore: cast_nullable_to_non_nullable
as String,evaInicial: freezed == evaInicial ? _self.evaInicial : evaInicial // ignore: cast_nullable_to_non_nullable
as int?,evaFinal: freezed == evaFinal ? _self.evaFinal : evaFinal // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [EvolucionEvaPunto].
extension EvolucionEvaPuntoPatterns on EvolucionEvaPunto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvolucionEvaPunto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvolucionEvaPunto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvolucionEvaPunto value)  $default,){
final _that = this;
switch (_that) {
case _EvolucionEvaPunto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvolucionEvaPunto value)?  $default,){
final _that = this;
switch (_that) {
case _EvolucionEvaPunto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int citaId,  String fecha,  int? evaInicial,  int? evaFinal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvolucionEvaPunto() when $default != null:
return $default(_that.citaId,_that.fecha,_that.evaInicial,_that.evaFinal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int citaId,  String fecha,  int? evaInicial,  int? evaFinal)  $default,) {final _that = this;
switch (_that) {
case _EvolucionEvaPunto():
return $default(_that.citaId,_that.fecha,_that.evaInicial,_that.evaFinal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int citaId,  String fecha,  int? evaInicial,  int? evaFinal)?  $default,) {final _that = this;
switch (_that) {
case _EvolucionEvaPunto() when $default != null:
return $default(_that.citaId,_that.fecha,_that.evaInicial,_that.evaFinal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EvolucionEvaPunto implements EvolucionEvaPunto {
  const _EvolucionEvaPunto({required this.citaId, required this.fecha, this.evaInicial, this.evaFinal});
  factory _EvolucionEvaPunto.fromJson(Map<String, dynamic> json) => _$EvolucionEvaPuntoFromJson(json);

@override final  int citaId;
@override final  String fecha;
@override final  int? evaInicial;
@override final  int? evaFinal;

/// Create a copy of EvolucionEvaPunto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvolucionEvaPuntoCopyWith<_EvolucionEvaPunto> get copyWith => __$EvolucionEvaPuntoCopyWithImpl<_EvolucionEvaPunto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvolucionEvaPuntoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvolucionEvaPunto&&(identical(other.citaId, citaId) || other.citaId == citaId)&&(identical(other.fecha, fecha) || other.fecha == fecha)&&(identical(other.evaInicial, evaInicial) || other.evaInicial == evaInicial)&&(identical(other.evaFinal, evaFinal) || other.evaFinal == evaFinal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,citaId,fecha,evaInicial,evaFinal);
}

@override
String toString() {
    return 'EvolucionEvaPunto(citaId: $citaId, fecha: $fecha, evaInicial: $evaInicial, evaFinal: $evaFinal)';
}


}

/// @nodoc
abstract mixin class _$EvolucionEvaPuntoCopyWith<$Res> implements $EvolucionEvaPuntoCopyWith<$Res> {
  factory _$EvolucionEvaPuntoCopyWith(_EvolucionEvaPunto value, $Res Function(_EvolucionEvaPunto) _then) = __$EvolucionEvaPuntoCopyWithImpl;
@override @useResult
$Res call({
 int citaId, String fecha, int? evaInicial, int? evaFinal
});




}
/// @nodoc
class __$EvolucionEvaPuntoCopyWithImpl<$Res>
    implements _$EvolucionEvaPuntoCopyWith<$Res> {
  __$EvolucionEvaPuntoCopyWithImpl(this._self, this._then);

  final _EvolucionEvaPunto _self;
  final $Res Function(_EvolucionEvaPunto) _then;

/// Create a copy of EvolucionEvaPunto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? citaId = null,Object? fecha = null,Object? evaInicial = freezed,Object? evaFinal = freezed,}) {
  return _then(_EvolucionEvaPunto(
citaId: null == citaId ? _self.citaId : citaId // ignore: cast_nullable_to_non_nullable
as int,fecha: null == fecha ? _self.fecha : fecha // ignore: cast_nullable_to_non_nullable
as String,evaInicial: freezed == evaInicial ? _self.evaInicial : evaInicial // ignore: cast_nullable_to_non_nullable
as int?,evaFinal: freezed == evaFinal ? _self.evaFinal : evaFinal // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$PlanTratamiento {

 int get id; int get pacienteId; int get fisioterapeutaId; String get diagnostico; String? get objetivo; String get estado; String? get fechaInicio; String? get fechaCierre; int get sesionesPrescritas; int get sesionesRealizadas; int get sesionesRestantes; String? get ultimaSesion; bool get alcanzoPrescritas; List<EvolucionEvaPunto> get evolucion;
/// Create a copy of PlanTratamiento
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlanTratamientoCopyWith<PlanTratamiento> get copyWith => _$PlanTratamientoCopyWithImpl<PlanTratamiento>(this as PlanTratamiento, _$identity);

  /// Serializes this PlanTratamiento to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlanTratamiento;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlanTratamiento&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.pacienteId, _this.pacienteId) || other.pacienteId == _this.pacienteId)&&(identical(other.fisioterapeutaId, _this.fisioterapeutaId) || other.fisioterapeutaId == _this.fisioterapeutaId)&&(identical(other.diagnostico, _this.diagnostico) || other.diagnostico == _this.diagnostico)&&(identical(other.objetivo, _this.objetivo) || other.objetivo == _this.objetivo)&&(identical(other.estado, _this.estado) || other.estado == _this.estado)&&(identical(other.fechaInicio, _this.fechaInicio) || other.fechaInicio == _this.fechaInicio)&&(identical(other.fechaCierre, _this.fechaCierre) || other.fechaCierre == _this.fechaCierre)&&(identical(other.sesionesPrescritas, _this.sesionesPrescritas) || other.sesionesPrescritas == _this.sesionesPrescritas)&&(identical(other.sesionesRealizadas, _this.sesionesRealizadas) || other.sesionesRealizadas == _this.sesionesRealizadas)&&(identical(other.sesionesRestantes, _this.sesionesRestantes) || other.sesionesRestantes == _this.sesionesRestantes)&&(identical(other.ultimaSesion, _this.ultimaSesion) || other.ultimaSesion == _this.ultimaSesion)&&(identical(other.alcanzoPrescritas, _this.alcanzoPrescritas) || other.alcanzoPrescritas == _this.alcanzoPrescritas)&&const DeepCollectionEquality().equals(other.evolucion, _this.evolucion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlanTratamiento;
  return Object.hash(runtimeType,_this.id,_this.pacienteId,_this.fisioterapeutaId,_this.diagnostico,_this.objetivo,_this.estado,_this.fechaInicio,_this.fechaCierre,_this.sesionesPrescritas,_this.sesionesRealizadas,_this.sesionesRestantes,_this.ultimaSesion,_this.alcanzoPrescritas,const DeepCollectionEquality().hash(_this.evolucion));
}

@override
String toString() {
  final _this = this as PlanTratamiento;
  return 'PlanTratamiento(id: ${_this.id}, pacienteId: ${_this.pacienteId}, fisioterapeutaId: ${_this.fisioterapeutaId}, diagnostico: ${_this.diagnostico}, objetivo: ${_this.objetivo}, estado: ${_this.estado}, fechaInicio: ${_this.fechaInicio}, fechaCierre: ${_this.fechaCierre}, sesionesPrescritas: ${_this.sesionesPrescritas}, sesionesRealizadas: ${_this.sesionesRealizadas}, sesionesRestantes: ${_this.sesionesRestantes}, ultimaSesion: ${_this.ultimaSesion}, alcanzoPrescritas: ${_this.alcanzoPrescritas}, evolucion: ${_this.evolucion})';
}


}

/// @nodoc
abstract mixin class $PlanTratamientoCopyWith<$Res>  {
  factory $PlanTratamientoCopyWith(PlanTratamiento value, $Res Function(PlanTratamiento) _then) = _$PlanTratamientoCopyWithImpl;
@useResult
$Res call({
 int id, int pacienteId, int fisioterapeutaId, String diagnostico, String? objetivo, String estado, String? fechaInicio, String? fechaCierre, int sesionesPrescritas, int sesionesRealizadas, int sesionesRestantes, String? ultimaSesion, bool alcanzoPrescritas, List<EvolucionEvaPunto> evolucion
});




}
/// @nodoc
class _$PlanTratamientoCopyWithImpl<$Res>
    implements $PlanTratamientoCopyWith<$Res> {
  _$PlanTratamientoCopyWithImpl(this._self, this._then);

  final PlanTratamiento _self;
  final $Res Function(PlanTratamiento) _then;

/// Create a copy of PlanTratamiento
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? pacienteId = null,Object? fisioterapeutaId = null,Object? diagnostico = null,Object? objetivo = freezed,Object? estado = null,Object? fechaInicio = freezed,Object? fechaCierre = freezed,Object? sesionesPrescritas = null,Object? sesionesRealizadas = null,Object? sesionesRestantes = null,Object? ultimaSesion = freezed,Object? alcanzoPrescritas = null,Object? evolucion = null,}) {
  return _then(PlanTratamiento(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,pacienteId: null == pacienteId ? _self.pacienteId : pacienteId // ignore: cast_nullable_to_non_nullable
as int,fisioterapeutaId: null == fisioterapeutaId ? _self.fisioterapeutaId : fisioterapeutaId // ignore: cast_nullable_to_non_nullable
as int,diagnostico: null == diagnostico ? _self.diagnostico : diagnostico // ignore: cast_nullable_to_non_nullable
as String,objetivo: freezed == objetivo ? _self.objetivo : objetivo // ignore: cast_nullable_to_non_nullable
as String?,estado: null == estado ? _self.estado : estado // ignore: cast_nullable_to_non_nullable
as String,fechaInicio: freezed == fechaInicio ? _self.fechaInicio : fechaInicio // ignore: cast_nullable_to_non_nullable
as String?,fechaCierre: freezed == fechaCierre ? _self.fechaCierre : fechaCierre // ignore: cast_nullable_to_non_nullable
as String?,sesionesPrescritas: null == sesionesPrescritas ? _self.sesionesPrescritas : sesionesPrescritas // ignore: cast_nullable_to_non_nullable
as int,sesionesRealizadas: null == sesionesRealizadas ? _self.sesionesRealizadas : sesionesRealizadas // ignore: cast_nullable_to_non_nullable
as int,sesionesRestantes: null == sesionesRestantes ? _self.sesionesRestantes : sesionesRestantes // ignore: cast_nullable_to_non_nullable
as int,ultimaSesion: freezed == ultimaSesion ? _self.ultimaSesion : ultimaSesion // ignore: cast_nullable_to_non_nullable
as String?,alcanzoPrescritas: null == alcanzoPrescritas ? _self.alcanzoPrescritas : alcanzoPrescritas // ignore: cast_nullable_to_non_nullable
as bool,evolucion: null == evolucion ? _self.evolucion : evolucion // ignore: cast_nullable_to_non_nullable
as List<EvolucionEvaPunto>,
  ));
}

}


/// Adds pattern-matching-related methods to [PlanTratamiento].
extension PlanTratamientoPatterns on PlanTratamiento {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlanTratamiento value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlanTratamiento() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlanTratamiento value)  $default,){
final _that = this;
switch (_that) {
case _PlanTratamiento():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlanTratamiento value)?  $default,){
final _that = this;
switch (_that) {
case _PlanTratamiento() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int pacienteId,  int fisioterapeutaId,  String diagnostico,  String? objetivo,  String estado,  String? fechaInicio,  String? fechaCierre,  int sesionesPrescritas,  int sesionesRealizadas,  int sesionesRestantes,  String? ultimaSesion,  bool alcanzoPrescritas,  List<EvolucionEvaPunto> evolucion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlanTratamiento() when $default != null:
return $default(_that.id,_that.pacienteId,_that.fisioterapeutaId,_that.diagnostico,_that.objetivo,_that.estado,_that.fechaInicio,_that.fechaCierre,_that.sesionesPrescritas,_that.sesionesRealizadas,_that.sesionesRestantes,_that.ultimaSesion,_that.alcanzoPrescritas,_that.evolucion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int pacienteId,  int fisioterapeutaId,  String diagnostico,  String? objetivo,  String estado,  String? fechaInicio,  String? fechaCierre,  int sesionesPrescritas,  int sesionesRealizadas,  int sesionesRestantes,  String? ultimaSesion,  bool alcanzoPrescritas,  List<EvolucionEvaPunto> evolucion)  $default,) {final _that = this;
switch (_that) {
case _PlanTratamiento():
return $default(_that.id,_that.pacienteId,_that.fisioterapeutaId,_that.diagnostico,_that.objetivo,_that.estado,_that.fechaInicio,_that.fechaCierre,_that.sesionesPrescritas,_that.sesionesRealizadas,_that.sesionesRestantes,_that.ultimaSesion,_that.alcanzoPrescritas,_that.evolucion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int pacienteId,  int fisioterapeutaId,  String diagnostico,  String? objetivo,  String estado,  String? fechaInicio,  String? fechaCierre,  int sesionesPrescritas,  int sesionesRealizadas,  int sesionesRestantes,  String? ultimaSesion,  bool alcanzoPrescritas,  List<EvolucionEvaPunto> evolucion)?  $default,) {final _that = this;
switch (_that) {
case _PlanTratamiento() when $default != null:
return $default(_that.id,_that.pacienteId,_that.fisioterapeutaId,_that.diagnostico,_that.objetivo,_that.estado,_that.fechaInicio,_that.fechaCierre,_that.sesionesPrescritas,_that.sesionesRealizadas,_that.sesionesRestantes,_that.ultimaSesion,_that.alcanzoPrescritas,_that.evolucion);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlanTratamiento implements PlanTratamiento {
  const _PlanTratamiento({required this.id, required this.pacienteId, required this.fisioterapeutaId, required this.diagnostico, this.objetivo, required this.estado, this.fechaInicio, this.fechaCierre, required this.sesionesPrescritas, required this.sesionesRealizadas, required this.sesionesRestantes, this.ultimaSesion, this.alcanzoPrescritas = false,  List<EvolucionEvaPunto> evolucion = const <EvolucionEvaPunto>[]}): _evolucion = evolucion;
  factory _PlanTratamiento.fromJson(Map<String, dynamic> json) => _$PlanTratamientoFromJson(json);

@override final  int id;
@override final  int pacienteId;
@override final  int fisioterapeutaId;
@override final  String diagnostico;
@override final  String? objetivo;
@override final  String estado;
@override final  String? fechaInicio;
@override final  String? fechaCierre;
@override final  int sesionesPrescritas;
@override final  int sesionesRealizadas;
@override final  int sesionesRestantes;
@override final  String? ultimaSesion;
@override@JsonKey() final  bool alcanzoPrescritas;
 final  List<EvolucionEvaPunto> _evolucion;
@override@JsonKey() List<EvolucionEvaPunto> get evolucion {
  if (_evolucion is EqualUnmodifiableListView) return _evolucion;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_evolucion);
}


/// Create a copy of PlanTratamiento
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlanTratamientoCopyWith<_PlanTratamiento> get copyWith => __$PlanTratamientoCopyWithImpl<_PlanTratamiento>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlanTratamientoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlanTratamiento&&(identical(other.id, id) || other.id == id)&&(identical(other.pacienteId, pacienteId) || other.pacienteId == pacienteId)&&(identical(other.fisioterapeutaId, fisioterapeutaId) || other.fisioterapeutaId == fisioterapeutaId)&&(identical(other.diagnostico, diagnostico) || other.diagnostico == diagnostico)&&(identical(other.objetivo, objetivo) || other.objetivo == objetivo)&&(identical(other.estado, estado) || other.estado == estado)&&(identical(other.fechaInicio, fechaInicio) || other.fechaInicio == fechaInicio)&&(identical(other.fechaCierre, fechaCierre) || other.fechaCierre == fechaCierre)&&(identical(other.sesionesPrescritas, sesionesPrescritas) || other.sesionesPrescritas == sesionesPrescritas)&&(identical(other.sesionesRealizadas, sesionesRealizadas) || other.sesionesRealizadas == sesionesRealizadas)&&(identical(other.sesionesRestantes, sesionesRestantes) || other.sesionesRestantes == sesionesRestantes)&&(identical(other.ultimaSesion, ultimaSesion) || other.ultimaSesion == ultimaSesion)&&(identical(other.alcanzoPrescritas, alcanzoPrescritas) || other.alcanzoPrescritas == alcanzoPrescritas)&&const DeepCollectionEquality().equals(other.evolucion, _evolucion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,pacienteId,fisioterapeutaId,diagnostico,objetivo,estado,fechaInicio,fechaCierre,sesionesPrescritas,sesionesRealizadas,sesionesRestantes,ultimaSesion,alcanzoPrescritas,const DeepCollectionEquality().hash(_evolucion));
}

@override
String toString() {
    return 'PlanTratamiento(id: $id, pacienteId: $pacienteId, fisioterapeutaId: $fisioterapeutaId, diagnostico: $diagnostico, objetivo: $objetivo, estado: $estado, fechaInicio: $fechaInicio, fechaCierre: $fechaCierre, sesionesPrescritas: $sesionesPrescritas, sesionesRealizadas: $sesionesRealizadas, sesionesRestantes: $sesionesRestantes, ultimaSesion: $ultimaSesion, alcanzoPrescritas: $alcanzoPrescritas, evolucion: $evolucion)';
}


}

/// @nodoc
abstract mixin class _$PlanTratamientoCopyWith<$Res> implements $PlanTratamientoCopyWith<$Res> {
  factory _$PlanTratamientoCopyWith(_PlanTratamiento value, $Res Function(_PlanTratamiento) _then) = __$PlanTratamientoCopyWithImpl;
@override @useResult
$Res call({
 int id, int pacienteId, int fisioterapeutaId, String diagnostico, String? objetivo, String estado, String? fechaInicio, String? fechaCierre, int sesionesPrescritas, int sesionesRealizadas, int sesionesRestantes, String? ultimaSesion, bool alcanzoPrescritas, List<EvolucionEvaPunto> evolucion
});




}
/// @nodoc
class __$PlanTratamientoCopyWithImpl<$Res>
    implements _$PlanTratamientoCopyWith<$Res> {
  __$PlanTratamientoCopyWithImpl(this._self, this._then);

  final _PlanTratamiento _self;
  final $Res Function(_PlanTratamiento) _then;

/// Create a copy of PlanTratamiento
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? pacienteId = null,Object? fisioterapeutaId = null,Object? diagnostico = null,Object? objetivo = freezed,Object? estado = null,Object? fechaInicio = freezed,Object? fechaCierre = freezed,Object? sesionesPrescritas = null,Object? sesionesRealizadas = null,Object? sesionesRestantes = null,Object? ultimaSesion = freezed,Object? alcanzoPrescritas = null,Object? evolucion = null,}) {
  return _then(_PlanTratamiento(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,pacienteId: null == pacienteId ? _self.pacienteId : pacienteId // ignore: cast_nullable_to_non_nullable
as int,fisioterapeutaId: null == fisioterapeutaId ? _self.fisioterapeutaId : fisioterapeutaId // ignore: cast_nullable_to_non_nullable
as int,diagnostico: null == diagnostico ? _self.diagnostico : diagnostico // ignore: cast_nullable_to_non_nullable
as String,objetivo: freezed == objetivo ? _self.objetivo : objetivo // ignore: cast_nullable_to_non_nullable
as String?,estado: null == estado ? _self.estado : estado // ignore: cast_nullable_to_non_nullable
as String,fechaInicio: freezed == fechaInicio ? _self.fechaInicio : fechaInicio // ignore: cast_nullable_to_non_nullable
as String?,fechaCierre: freezed == fechaCierre ? _self.fechaCierre : fechaCierre // ignore: cast_nullable_to_non_nullable
as String?,sesionesPrescritas: null == sesionesPrescritas ? _self.sesionesPrescritas : sesionesPrescritas // ignore: cast_nullable_to_non_nullable
as int,sesionesRealizadas: null == sesionesRealizadas ? _self.sesionesRealizadas : sesionesRealizadas // ignore: cast_nullable_to_non_nullable
as int,sesionesRestantes: null == sesionesRestantes ? _self.sesionesRestantes : sesionesRestantes // ignore: cast_nullable_to_non_nullable
as int,ultimaSesion: freezed == ultimaSesion ? _self.ultimaSesion : ultimaSesion // ignore: cast_nullable_to_non_nullable
as String?,alcanzoPrescritas: null == alcanzoPrescritas ? _self.alcanzoPrescritas : alcanzoPrescritas // ignore: cast_nullable_to_non_nullable
as bool,evolucion: null == evolucion ? _self._evolucion : evolucion // ignore: cast_nullable_to_non_nullable
as List<EvolucionEvaPunto>,
  ));
}


}

// dart format on
