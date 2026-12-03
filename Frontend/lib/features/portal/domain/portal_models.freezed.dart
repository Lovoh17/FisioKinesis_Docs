// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'portal_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReservaPortalResult {

 Cita get cita; Orden get orden; String? get expiraEn;
/// Create a copy of ReservaPortalResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReservaPortalResultCopyWith<ReservaPortalResult> get copyWith => _$ReservaPortalResultCopyWithImpl<ReservaPortalResult>(this as ReservaPortalResult, _$identity);

  /// Serializes this ReservaPortalResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReservaPortalResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReservaPortalResult&&(identical(other.cita, _this.cita) || other.cita == _this.cita)&&(identical(other.orden, _this.orden) || other.orden == _this.orden)&&(identical(other.expiraEn, _this.expiraEn) || other.expiraEn == _this.expiraEn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReservaPortalResult;
  return Object.hash(runtimeType,_this.cita,_this.orden,_this.expiraEn);
}

@override
String toString() {
  final _this = this as ReservaPortalResult;
  return 'ReservaPortalResult(cita: ${_this.cita}, orden: ${_this.orden}, expiraEn: ${_this.expiraEn})';
}


}

/// @nodoc
abstract mixin class $ReservaPortalResultCopyWith<$Res>  {
  factory $ReservaPortalResultCopyWith(ReservaPortalResult value, $Res Function(ReservaPortalResult) _then) = _$ReservaPortalResultCopyWithImpl;
@useResult
$Res call({
 Cita cita, Orden orden, String? expiraEn
});


$CitaCopyWith<$Res> get cita;$OrdenCopyWith<$Res> get orden;

}
/// @nodoc
class _$ReservaPortalResultCopyWithImpl<$Res>
    implements $ReservaPortalResultCopyWith<$Res> {
  _$ReservaPortalResultCopyWithImpl(this._self, this._then);

  final ReservaPortalResult _self;
  final $Res Function(ReservaPortalResult) _then;

/// Create a copy of ReservaPortalResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cita = null,Object? orden = null,Object? expiraEn = freezed,}) {
  return _then(ReservaPortalResult(
cita: null == cita ? _self.cita : cita // ignore: cast_nullable_to_non_nullable
as Cita,orden: null == orden ? _self.orden : orden // ignore: cast_nullable_to_non_nullable
as Orden,expiraEn: freezed == expiraEn ? _self.expiraEn : expiraEn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ReservaPortalResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CitaCopyWith<$Res> get cita {
  
  return $CitaCopyWith<$Res>(_self.cita, (value) {
    return _then(_self.copyWith(cita: value));
  });
}/// Create a copy of ReservaPortalResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrdenCopyWith<$Res> get orden {
  
  return $OrdenCopyWith<$Res>(_self.orden, (value) {
    return _then(_self.copyWith(orden: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReservaPortalResult].
extension ReservaPortalResultPatterns on ReservaPortalResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReservaPortalResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReservaPortalResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReservaPortalResult value)  $default,){
final _that = this;
switch (_that) {
case _ReservaPortalResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReservaPortalResult value)?  $default,){
final _that = this;
switch (_that) {
case _ReservaPortalResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Cita cita,  Orden orden,  String? expiraEn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReservaPortalResult() when $default != null:
return $default(_that.cita,_that.orden,_that.expiraEn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Cita cita,  Orden orden,  String? expiraEn)  $default,) {final _that = this;
switch (_that) {
case _ReservaPortalResult():
return $default(_that.cita,_that.orden,_that.expiraEn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Cita cita,  Orden orden,  String? expiraEn)?  $default,) {final _that = this;
switch (_that) {
case _ReservaPortalResult() when $default != null:
return $default(_that.cita,_that.orden,_that.expiraEn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReservaPortalResult implements ReservaPortalResult {
  const _ReservaPortalResult({required this.cita, required this.orden, this.expiraEn});
  factory _ReservaPortalResult.fromJson(Map<String, dynamic> json) => _$ReservaPortalResultFromJson(json);

@override final  Cita cita;
@override final  Orden orden;
@override final  String? expiraEn;

/// Create a copy of ReservaPortalResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReservaPortalResultCopyWith<_ReservaPortalResult> get copyWith => __$ReservaPortalResultCopyWithImpl<_ReservaPortalResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReservaPortalResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReservaPortalResult&&(identical(other.cita, cita) || other.cita == cita)&&(identical(other.orden, orden) || other.orden == orden)&&(identical(other.expiraEn, expiraEn) || other.expiraEn == expiraEn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,cita,orden,expiraEn);
}

@override
String toString() {
    return 'ReservaPortalResult(cita: $cita, orden: $orden, expiraEn: $expiraEn)';
}


}

/// @nodoc
abstract mixin class _$ReservaPortalResultCopyWith<$Res> implements $ReservaPortalResultCopyWith<$Res> {
  factory _$ReservaPortalResultCopyWith(_ReservaPortalResult value, $Res Function(_ReservaPortalResult) _then) = __$ReservaPortalResultCopyWithImpl;
@override @useResult
$Res call({
 Cita cita, Orden orden, String? expiraEn
});


@override $CitaCopyWith<$Res> get cita;@override $OrdenCopyWith<$Res> get orden;

}
/// @nodoc
class __$ReservaPortalResultCopyWithImpl<$Res>
    implements _$ReservaPortalResultCopyWith<$Res> {
  __$ReservaPortalResultCopyWithImpl(this._self, this._then);

  final _ReservaPortalResult _self;
  final $Res Function(_ReservaPortalResult) _then;

/// Create a copy of ReservaPortalResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cita = null,Object? orden = null,Object? expiraEn = freezed,}) {
  return _then(_ReservaPortalResult(
cita: null == cita ? _self.cita : cita // ignore: cast_nullable_to_non_nullable
as Cita,orden: null == orden ? _self.orden : orden // ignore: cast_nullable_to_non_nullable
as Orden,expiraEn: freezed == expiraEn ? _self.expiraEn : expiraEn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ReservaPortalResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CitaCopyWith<$Res> get cita {
  
  return $CitaCopyWith<$Res>(_self.cita, (value) {
    return _then(_self.copyWith(cita: value));
  });
}/// Create a copy of ReservaPortalResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrdenCopyWith<$Res> get orden {
  
  return $OrdenCopyWith<$Res>(_self.orden, (value) {
    return _then(_self.copyWith(orden: value));
  });
}
}


/// @nodoc
mixin _$MisCitasPortal {

 List<Cita> get proximas; List<Cita> get historial;
/// Create a copy of MisCitasPortal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MisCitasPortalCopyWith<MisCitasPortal> get copyWith => _$MisCitasPortalCopyWithImpl<MisCitasPortal>(this as MisCitasPortal, _$identity);

  /// Serializes this MisCitasPortal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MisCitasPortal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MisCitasPortal&&const DeepCollectionEquality().equals(other.proximas, _this.proximas)&&const DeepCollectionEquality().equals(other.historial, _this.historial));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MisCitasPortal;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.proximas),const DeepCollectionEquality().hash(_this.historial));
}

@override
String toString() {
  final _this = this as MisCitasPortal;
  return 'MisCitasPortal(proximas: ${_this.proximas}, historial: ${_this.historial})';
}


}

/// @nodoc
abstract mixin class $MisCitasPortalCopyWith<$Res>  {
  factory $MisCitasPortalCopyWith(MisCitasPortal value, $Res Function(MisCitasPortal) _then) = _$MisCitasPortalCopyWithImpl;
@useResult
$Res call({
 List<Cita> proximas, List<Cita> historial
});




}
/// @nodoc
class _$MisCitasPortalCopyWithImpl<$Res>
    implements $MisCitasPortalCopyWith<$Res> {
  _$MisCitasPortalCopyWithImpl(this._self, this._then);

  final MisCitasPortal _self;
  final $Res Function(MisCitasPortal) _then;

/// Create a copy of MisCitasPortal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? proximas = null,Object? historial = null,}) {
  return _then(MisCitasPortal(
proximas: null == proximas ? _self.proximas : proximas // ignore: cast_nullable_to_non_nullable
as List<Cita>,historial: null == historial ? _self.historial : historial // ignore: cast_nullable_to_non_nullable
as List<Cita>,
  ));
}

}


/// Adds pattern-matching-related methods to [MisCitasPortal].
extension MisCitasPortalPatterns on MisCitasPortal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MisCitasPortal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MisCitasPortal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MisCitasPortal value)  $default,){
final _that = this;
switch (_that) {
case _MisCitasPortal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MisCitasPortal value)?  $default,){
final _that = this;
switch (_that) {
case _MisCitasPortal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Cita> proximas,  List<Cita> historial)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MisCitasPortal() when $default != null:
return $default(_that.proximas,_that.historial);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Cita> proximas,  List<Cita> historial)  $default,) {final _that = this;
switch (_that) {
case _MisCitasPortal():
return $default(_that.proximas,_that.historial);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Cita> proximas,  List<Cita> historial)?  $default,) {final _that = this;
switch (_that) {
case _MisCitasPortal() when $default != null:
return $default(_that.proximas,_that.historial);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MisCitasPortal implements MisCitasPortal {
  const _MisCitasPortal({ List<Cita> proximas = const <Cita>[],  List<Cita> historial = const <Cita>[]}): _proximas = proximas,_historial = historial;
  factory _MisCitasPortal.fromJson(Map<String, dynamic> json) => _$MisCitasPortalFromJson(json);

 final  List<Cita> _proximas;
@override@JsonKey() List<Cita> get proximas {
  if (_proximas is EqualUnmodifiableListView) return _proximas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_proximas);
}

 final  List<Cita> _historial;
@override@JsonKey() List<Cita> get historial {
  if (_historial is EqualUnmodifiableListView) return _historial;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_historial);
}


/// Create a copy of MisCitasPortal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MisCitasPortalCopyWith<_MisCitasPortal> get copyWith => __$MisCitasPortalCopyWithImpl<_MisCitasPortal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MisCitasPortalToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MisCitasPortal&&const DeepCollectionEquality().equals(other.proximas, _proximas)&&const DeepCollectionEquality().equals(other.historial, _historial));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_proximas),const DeepCollectionEquality().hash(_historial));
}

@override
String toString() {
    return 'MisCitasPortal(proximas: $proximas, historial: $historial)';
}


}

/// @nodoc
abstract mixin class _$MisCitasPortalCopyWith<$Res> implements $MisCitasPortalCopyWith<$Res> {
  factory _$MisCitasPortalCopyWith(_MisCitasPortal value, $Res Function(_MisCitasPortal) _then) = __$MisCitasPortalCopyWithImpl;
@override @useResult
$Res call({
 List<Cita> proximas, List<Cita> historial
});




}
/// @nodoc
class __$MisCitasPortalCopyWithImpl<$Res>
    implements _$MisCitasPortalCopyWith<$Res> {
  __$MisCitasPortalCopyWithImpl(this._self, this._then);

  final _MisCitasPortal _self;
  final $Res Function(_MisCitasPortal) _then;

/// Create a copy of MisCitasPortal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? proximas = null,Object? historial = null,}) {
  return _then(_MisCitasPortal(
proximas: null == proximas ? _self._proximas : proximas // ignore: cast_nullable_to_non_nullable
as List<Cita>,historial: null == historial ? _self._historial : historial // ignore: cast_nullable_to_non_nullable
as List<Cita>,
  ));
}


}

// dart format on
