// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_resumen.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DashboardResumen {

 String get fecha; String get alcance; CitasHoyResumen get citasHoy; OcupacionResumen get ocupacion; NoShowResumen get noShow30d; List<Cita> get proximasCitas; List<Cita> get porCerrar; int get porCerrarTotal; List<Cita>? get misCitasHoy; IngresosResumen? get ingresos; double? get porCobrar; ReservasCanalResumen? get reservasPorCanal30d; AlertasResumen? get alertas;
/// Create a copy of DashboardResumen
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardResumenCopyWith<DashboardResumen> get copyWith => _$DashboardResumenCopyWithImpl<DashboardResumen>(this as DashboardResumen, _$identity);

  /// Serializes this DashboardResumen to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DashboardResumen;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardResumen&&(identical(other.fecha, _this.fecha) || other.fecha == _this.fecha)&&(identical(other.alcance, _this.alcance) || other.alcance == _this.alcance)&&(identical(other.citasHoy, _this.citasHoy) || other.citasHoy == _this.citasHoy)&&(identical(other.ocupacion, _this.ocupacion) || other.ocupacion == _this.ocupacion)&&(identical(other.noShow30d, _this.noShow30d) || other.noShow30d == _this.noShow30d)&&const DeepCollectionEquality().equals(other.proximasCitas, _this.proximasCitas)&&const DeepCollectionEquality().equals(other.porCerrar, _this.porCerrar)&&(identical(other.porCerrarTotal, _this.porCerrarTotal) || other.porCerrarTotal == _this.porCerrarTotal)&&const DeepCollectionEquality().equals(other.misCitasHoy, _this.misCitasHoy)&&(identical(other.ingresos, _this.ingresos) || other.ingresos == _this.ingresos)&&(identical(other.porCobrar, _this.porCobrar) || other.porCobrar == _this.porCobrar)&&(identical(other.reservasPorCanal30d, _this.reservasPorCanal30d) || other.reservasPorCanal30d == _this.reservasPorCanal30d)&&(identical(other.alertas, _this.alertas) || other.alertas == _this.alertas));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DashboardResumen;
  return Object.hash(runtimeType,_this.fecha,_this.alcance,_this.citasHoy,_this.ocupacion,_this.noShow30d,const DeepCollectionEquality().hash(_this.proximasCitas),const DeepCollectionEquality().hash(_this.porCerrar),_this.porCerrarTotal,const DeepCollectionEquality().hash(_this.misCitasHoy),_this.ingresos,_this.porCobrar,_this.reservasPorCanal30d,_this.alertas);
}

@override
String toString() {
  final _this = this as DashboardResumen;
  return 'DashboardResumen(fecha: ${_this.fecha}, alcance: ${_this.alcance}, citasHoy: ${_this.citasHoy}, ocupacion: ${_this.ocupacion}, noShow30d: ${_this.noShow30d}, proximasCitas: ${_this.proximasCitas}, porCerrar: ${_this.porCerrar}, porCerrarTotal: ${_this.porCerrarTotal}, misCitasHoy: ${_this.misCitasHoy}, ingresos: ${_this.ingresos}, porCobrar: ${_this.porCobrar}, reservasPorCanal30d: ${_this.reservasPorCanal30d}, alertas: ${_this.alertas})';
}


}

/// @nodoc
abstract mixin class $DashboardResumenCopyWith<$Res>  {
  factory $DashboardResumenCopyWith(DashboardResumen value, $Res Function(DashboardResumen) _then) = _$DashboardResumenCopyWithImpl;
@useResult
$Res call({
 String fecha, String alcance, CitasHoyResumen citasHoy, OcupacionResumen ocupacion, NoShowResumen noShow30d, List<Cita> proximasCitas, List<Cita> porCerrar, int porCerrarTotal, List<Cita>? misCitasHoy, IngresosResumen? ingresos, double? porCobrar, ReservasCanalResumen? reservasPorCanal30d, AlertasResumen? alertas
});


$CitasHoyResumenCopyWith<$Res> get citasHoy;$OcupacionResumenCopyWith<$Res> get ocupacion;$NoShowResumenCopyWith<$Res> get noShow30d;$IngresosResumenCopyWith<$Res>? get ingresos;$ReservasCanalResumenCopyWith<$Res>? get reservasPorCanal30d;$AlertasResumenCopyWith<$Res>? get alertas;

}
/// @nodoc
class _$DashboardResumenCopyWithImpl<$Res>
    implements $DashboardResumenCopyWith<$Res> {
  _$DashboardResumenCopyWithImpl(this._self, this._then);

  final DashboardResumen _self;
  final $Res Function(DashboardResumen) _then;

/// Create a copy of DashboardResumen
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fecha = null,Object? alcance = null,Object? citasHoy = null,Object? ocupacion = null,Object? noShow30d = null,Object? proximasCitas = null,Object? porCerrar = null,Object? porCerrarTotal = null,Object? misCitasHoy = freezed,Object? ingresos = freezed,Object? porCobrar = freezed,Object? reservasPorCanal30d = freezed,Object? alertas = freezed,}) {
  return _then(DashboardResumen(
fecha: null == fecha ? _self.fecha : fecha // ignore: cast_nullable_to_non_nullable
as String,alcance: null == alcance ? _self.alcance : alcance // ignore: cast_nullable_to_non_nullable
as String,citasHoy: null == citasHoy ? _self.citasHoy : citasHoy // ignore: cast_nullable_to_non_nullable
as CitasHoyResumen,ocupacion: null == ocupacion ? _self.ocupacion : ocupacion // ignore: cast_nullable_to_non_nullable
as OcupacionResumen,noShow30d: null == noShow30d ? _self.noShow30d : noShow30d // ignore: cast_nullable_to_non_nullable
as NoShowResumen,proximasCitas: null == proximasCitas ? _self.proximasCitas : proximasCitas // ignore: cast_nullable_to_non_nullable
as List<Cita>,porCerrar: null == porCerrar ? _self.porCerrar : porCerrar // ignore: cast_nullable_to_non_nullable
as List<Cita>,porCerrarTotal: null == porCerrarTotal ? _self.porCerrarTotal : porCerrarTotal // ignore: cast_nullable_to_non_nullable
as int,misCitasHoy: freezed == misCitasHoy ? _self.misCitasHoy : misCitasHoy // ignore: cast_nullable_to_non_nullable
as List<Cita>?,ingresos: freezed == ingresos ? _self.ingresos : ingresos // ignore: cast_nullable_to_non_nullable
as IngresosResumen?,porCobrar: freezed == porCobrar ? _self.porCobrar : porCobrar // ignore: cast_nullable_to_non_nullable
as double?,reservasPorCanal30d: freezed == reservasPorCanal30d ? _self.reservasPorCanal30d : reservasPorCanal30d // ignore: cast_nullable_to_non_nullable
as ReservasCanalResumen?,alertas: freezed == alertas ? _self.alertas : alertas // ignore: cast_nullable_to_non_nullable
as AlertasResumen?,
  ));
}
/// Create a copy of DashboardResumen
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CitasHoyResumenCopyWith<$Res> get citasHoy {
  
  return $CitasHoyResumenCopyWith<$Res>(_self.citasHoy, (value) {
    return _then(_self.copyWith(citasHoy: value));
  });
}/// Create a copy of DashboardResumen
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OcupacionResumenCopyWith<$Res> get ocupacion {
  
  return $OcupacionResumenCopyWith<$Res>(_self.ocupacion, (value) {
    return _then(_self.copyWith(ocupacion: value));
  });
}/// Create a copy of DashboardResumen
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoShowResumenCopyWith<$Res> get noShow30d {
  
  return $NoShowResumenCopyWith<$Res>(_self.noShow30d, (value) {
    return _then(_self.copyWith(noShow30d: value));
  });
}/// Create a copy of DashboardResumen
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IngresosResumenCopyWith<$Res>? get ingresos {
    if (_self.ingresos == null) {
    return null;
  }

  return $IngresosResumenCopyWith<$Res>(_self.ingresos!, (value) {
    return _then(_self.copyWith(ingresos: value));
  });
}/// Create a copy of DashboardResumen
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReservasCanalResumenCopyWith<$Res>? get reservasPorCanal30d {
    if (_self.reservasPorCanal30d == null) {
    return null;
  }

  return $ReservasCanalResumenCopyWith<$Res>(_self.reservasPorCanal30d!, (value) {
    return _then(_self.copyWith(reservasPorCanal30d: value));
  });
}/// Create a copy of DashboardResumen
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AlertasResumenCopyWith<$Res>? get alertas {
    if (_self.alertas == null) {
    return null;
  }

  return $AlertasResumenCopyWith<$Res>(_self.alertas!, (value) {
    return _then(_self.copyWith(alertas: value));
  });
}
}


/// Adds pattern-matching-related methods to [DashboardResumen].
extension DashboardResumenPatterns on DashboardResumen {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardResumen value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardResumen() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardResumen value)  $default,){
final _that = this;
switch (_that) {
case _DashboardResumen():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardResumen value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardResumen() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String fecha,  String alcance,  CitasHoyResumen citasHoy,  OcupacionResumen ocupacion,  NoShowResumen noShow30d,  List<Cita> proximasCitas,  List<Cita> porCerrar,  int porCerrarTotal,  List<Cita>? misCitasHoy,  IngresosResumen? ingresos,  double? porCobrar,  ReservasCanalResumen? reservasPorCanal30d,  AlertasResumen? alertas)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardResumen() when $default != null:
return $default(_that.fecha,_that.alcance,_that.citasHoy,_that.ocupacion,_that.noShow30d,_that.proximasCitas,_that.porCerrar,_that.porCerrarTotal,_that.misCitasHoy,_that.ingresos,_that.porCobrar,_that.reservasPorCanal30d,_that.alertas);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String fecha,  String alcance,  CitasHoyResumen citasHoy,  OcupacionResumen ocupacion,  NoShowResumen noShow30d,  List<Cita> proximasCitas,  List<Cita> porCerrar,  int porCerrarTotal,  List<Cita>? misCitasHoy,  IngresosResumen? ingresos,  double? porCobrar,  ReservasCanalResumen? reservasPorCanal30d,  AlertasResumen? alertas)  $default,) {final _that = this;
switch (_that) {
case _DashboardResumen():
return $default(_that.fecha,_that.alcance,_that.citasHoy,_that.ocupacion,_that.noShow30d,_that.proximasCitas,_that.porCerrar,_that.porCerrarTotal,_that.misCitasHoy,_that.ingresos,_that.porCobrar,_that.reservasPorCanal30d,_that.alertas);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String fecha,  String alcance,  CitasHoyResumen citasHoy,  OcupacionResumen ocupacion,  NoShowResumen noShow30d,  List<Cita> proximasCitas,  List<Cita> porCerrar,  int porCerrarTotal,  List<Cita>? misCitasHoy,  IngresosResumen? ingresos,  double? porCobrar,  ReservasCanalResumen? reservasPorCanal30d,  AlertasResumen? alertas)?  $default,) {final _that = this;
switch (_that) {
case _DashboardResumen() when $default != null:
return $default(_that.fecha,_that.alcance,_that.citasHoy,_that.ocupacion,_that.noShow30d,_that.proximasCitas,_that.porCerrar,_that.porCerrarTotal,_that.misCitasHoy,_that.ingresos,_that.porCobrar,_that.reservasPorCanal30d,_that.alertas);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DashboardResumen implements DashboardResumen {
  const _DashboardResumen({required this.fecha, required this.alcance, required this.citasHoy, required this.ocupacion, required this.noShow30d,  List<Cita> proximasCitas = const <Cita>[],  List<Cita> porCerrar = const <Cita>[], this.porCerrarTotal = 0,  List<Cita>? misCitasHoy, this.ingresos, this.porCobrar, this.reservasPorCanal30d, this.alertas}): _proximasCitas = proximasCitas,_porCerrar = porCerrar,_misCitasHoy = misCitasHoy;
  factory _DashboardResumen.fromJson(Map<String, dynamic> json) => _$DashboardResumenFromJson(json);

@override final  String fecha;
@override final  String alcance;
@override final  CitasHoyResumen citasHoy;
@override final  OcupacionResumen ocupacion;
@override final  NoShowResumen noShow30d;
 final  List<Cita> _proximasCitas;
@override@JsonKey() List<Cita> get proximasCitas {
  if (_proximasCitas is EqualUnmodifiableListView) return _proximasCitas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_proximasCitas);
}

 final  List<Cita> _porCerrar;
@override@JsonKey() List<Cita> get porCerrar {
  if (_porCerrar is EqualUnmodifiableListView) return _porCerrar;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_porCerrar);
}

@override@JsonKey() final  int porCerrarTotal;
 final  List<Cita>? _misCitasHoy;
@override List<Cita>? get misCitasHoy {
  final value = _misCitasHoy;
  if (value == null) return null;
  if (_misCitasHoy is EqualUnmodifiableListView) return _misCitasHoy;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  IngresosResumen? ingresos;
@override final  double? porCobrar;
@override final  ReservasCanalResumen? reservasPorCanal30d;
@override final  AlertasResumen? alertas;

/// Create a copy of DashboardResumen
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardResumenCopyWith<_DashboardResumen> get copyWith => __$DashboardResumenCopyWithImpl<_DashboardResumen>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardResumenToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardResumen&&(identical(other.fecha, fecha) || other.fecha == fecha)&&(identical(other.alcance, alcance) || other.alcance == alcance)&&(identical(other.citasHoy, citasHoy) || other.citasHoy == citasHoy)&&(identical(other.ocupacion, ocupacion) || other.ocupacion == ocupacion)&&(identical(other.noShow30d, noShow30d) || other.noShow30d == noShow30d)&&const DeepCollectionEquality().equals(other.proximasCitas, _proximasCitas)&&const DeepCollectionEquality().equals(other.porCerrar, _porCerrar)&&(identical(other.porCerrarTotal, porCerrarTotal) || other.porCerrarTotal == porCerrarTotal)&&const DeepCollectionEquality().equals(other.misCitasHoy, _misCitasHoy)&&(identical(other.ingresos, ingresos) || other.ingresos == ingresos)&&(identical(other.porCobrar, porCobrar) || other.porCobrar == porCobrar)&&(identical(other.reservasPorCanal30d, reservasPorCanal30d) || other.reservasPorCanal30d == reservasPorCanal30d)&&(identical(other.alertas, alertas) || other.alertas == alertas));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,fecha,alcance,citasHoy,ocupacion,noShow30d,const DeepCollectionEquality().hash(_proximasCitas),const DeepCollectionEquality().hash(_porCerrar),porCerrarTotal,const DeepCollectionEquality().hash(_misCitasHoy),ingresos,porCobrar,reservasPorCanal30d,alertas);
}

@override
String toString() {
    return 'DashboardResumen(fecha: $fecha, alcance: $alcance, citasHoy: $citasHoy, ocupacion: $ocupacion, noShow30d: $noShow30d, proximasCitas: $proximasCitas, porCerrar: $porCerrar, porCerrarTotal: $porCerrarTotal, misCitasHoy: $misCitasHoy, ingresos: $ingresos, porCobrar: $porCobrar, reservasPorCanal30d: $reservasPorCanal30d, alertas: $alertas)';
}


}

/// @nodoc
abstract mixin class _$DashboardResumenCopyWith<$Res> implements $DashboardResumenCopyWith<$Res> {
  factory _$DashboardResumenCopyWith(_DashboardResumen value, $Res Function(_DashboardResumen) _then) = __$DashboardResumenCopyWithImpl;
@override @useResult
$Res call({
 String fecha, String alcance, CitasHoyResumen citasHoy, OcupacionResumen ocupacion, NoShowResumen noShow30d, List<Cita> proximasCitas, List<Cita> porCerrar, int porCerrarTotal, List<Cita>? misCitasHoy, IngresosResumen? ingresos, double? porCobrar, ReservasCanalResumen? reservasPorCanal30d, AlertasResumen? alertas
});


@override $CitasHoyResumenCopyWith<$Res> get citasHoy;@override $OcupacionResumenCopyWith<$Res> get ocupacion;@override $NoShowResumenCopyWith<$Res> get noShow30d;@override $IngresosResumenCopyWith<$Res>? get ingresos;@override $ReservasCanalResumenCopyWith<$Res>? get reservasPorCanal30d;@override $AlertasResumenCopyWith<$Res>? get alertas;

}
/// @nodoc
class __$DashboardResumenCopyWithImpl<$Res>
    implements _$DashboardResumenCopyWith<$Res> {
  __$DashboardResumenCopyWithImpl(this._self, this._then);

  final _DashboardResumen _self;
  final $Res Function(_DashboardResumen) _then;

/// Create a copy of DashboardResumen
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fecha = null,Object? alcance = null,Object? citasHoy = null,Object? ocupacion = null,Object? noShow30d = null,Object? proximasCitas = null,Object? porCerrar = null,Object? porCerrarTotal = null,Object? misCitasHoy = freezed,Object? ingresos = freezed,Object? porCobrar = freezed,Object? reservasPorCanal30d = freezed,Object? alertas = freezed,}) {
  return _then(_DashboardResumen(
fecha: null == fecha ? _self.fecha : fecha // ignore: cast_nullable_to_non_nullable
as String,alcance: null == alcance ? _self.alcance : alcance // ignore: cast_nullable_to_non_nullable
as String,citasHoy: null == citasHoy ? _self.citasHoy : citasHoy // ignore: cast_nullable_to_non_nullable
as CitasHoyResumen,ocupacion: null == ocupacion ? _self.ocupacion : ocupacion // ignore: cast_nullable_to_non_nullable
as OcupacionResumen,noShow30d: null == noShow30d ? _self.noShow30d : noShow30d // ignore: cast_nullable_to_non_nullable
as NoShowResumen,proximasCitas: null == proximasCitas ? _self._proximasCitas : proximasCitas // ignore: cast_nullable_to_non_nullable
as List<Cita>,porCerrar: null == porCerrar ? _self._porCerrar : porCerrar // ignore: cast_nullable_to_non_nullable
as List<Cita>,porCerrarTotal: null == porCerrarTotal ? _self.porCerrarTotal : porCerrarTotal // ignore: cast_nullable_to_non_nullable
as int,misCitasHoy: freezed == misCitasHoy ? _self._misCitasHoy : misCitasHoy // ignore: cast_nullable_to_non_nullable
as List<Cita>?,ingresos: freezed == ingresos ? _self.ingresos : ingresos // ignore: cast_nullable_to_non_nullable
as IngresosResumen?,porCobrar: freezed == porCobrar ? _self.porCobrar : porCobrar // ignore: cast_nullable_to_non_nullable
as double?,reservasPorCanal30d: freezed == reservasPorCanal30d ? _self.reservasPorCanal30d : reservasPorCanal30d // ignore: cast_nullable_to_non_nullable
as ReservasCanalResumen?,alertas: freezed == alertas ? _self.alertas : alertas // ignore: cast_nullable_to_non_nullable
as AlertasResumen?,
  ));
}

/// Create a copy of DashboardResumen
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CitasHoyResumenCopyWith<$Res> get citasHoy {
  
  return $CitasHoyResumenCopyWith<$Res>(_self.citasHoy, (value) {
    return _then(_self.copyWith(citasHoy: value));
  });
}/// Create a copy of DashboardResumen
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OcupacionResumenCopyWith<$Res> get ocupacion {
  
  return $OcupacionResumenCopyWith<$Res>(_self.ocupacion, (value) {
    return _then(_self.copyWith(ocupacion: value));
  });
}/// Create a copy of DashboardResumen
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoShowResumenCopyWith<$Res> get noShow30d {
  
  return $NoShowResumenCopyWith<$Res>(_self.noShow30d, (value) {
    return _then(_self.copyWith(noShow30d: value));
  });
}/// Create a copy of DashboardResumen
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IngresosResumenCopyWith<$Res>? get ingresos {
    if (_self.ingresos == null) {
    return null;
  }

  return $IngresosResumenCopyWith<$Res>(_self.ingresos!, (value) {
    return _then(_self.copyWith(ingresos: value));
  });
}/// Create a copy of DashboardResumen
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReservasCanalResumenCopyWith<$Res>? get reservasPorCanal30d {
    if (_self.reservasPorCanal30d == null) {
    return null;
  }

  return $ReservasCanalResumenCopyWith<$Res>(_self.reservasPorCanal30d!, (value) {
    return _then(_self.copyWith(reservasPorCanal30d: value));
  });
}/// Create a copy of DashboardResumen
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AlertasResumenCopyWith<$Res>? get alertas {
    if (_self.alertas == null) {
    return null;
  }

  return $AlertasResumenCopyWith<$Res>(_self.alertas!, (value) {
    return _then(_self.copyWith(alertas: value));
  });
}
}


/// @nodoc
mixin _$CitasHoyResumen {

 int get total; Map<String, int> get porEstado;
/// Create a copy of CitasHoyResumen
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CitasHoyResumenCopyWith<CitasHoyResumen> get copyWith => _$CitasHoyResumenCopyWithImpl<CitasHoyResumen>(this as CitasHoyResumen, _$identity);

  /// Serializes this CitasHoyResumen to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CitasHoyResumen;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CitasHoyResumen&&(identical(other.total, _this.total) || other.total == _this.total)&&const DeepCollectionEquality().equals(other.porEstado, _this.porEstado));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CitasHoyResumen;
  return Object.hash(runtimeType,_this.total,const DeepCollectionEquality().hash(_this.porEstado));
}

@override
String toString() {
  final _this = this as CitasHoyResumen;
  return 'CitasHoyResumen(total: ${_this.total}, porEstado: ${_this.porEstado})';
}


}

/// @nodoc
abstract mixin class $CitasHoyResumenCopyWith<$Res>  {
  factory $CitasHoyResumenCopyWith(CitasHoyResumen value, $Res Function(CitasHoyResumen) _then) = _$CitasHoyResumenCopyWithImpl;
@useResult
$Res call({
 int total, Map<String, int> porEstado
});




}
/// @nodoc
class _$CitasHoyResumenCopyWithImpl<$Res>
    implements $CitasHoyResumenCopyWith<$Res> {
  _$CitasHoyResumenCopyWithImpl(this._self, this._then);

  final CitasHoyResumen _self;
  final $Res Function(CitasHoyResumen) _then;

/// Create a copy of CitasHoyResumen
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? total = null,Object? porEstado = null,}) {
  return _then(CitasHoyResumen(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,porEstado: null == porEstado ? _self.porEstado : porEstado // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}

}


/// Adds pattern-matching-related methods to [CitasHoyResumen].
extension CitasHoyResumenPatterns on CitasHoyResumen {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CitasHoyResumen value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CitasHoyResumen() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CitasHoyResumen value)  $default,){
final _that = this;
switch (_that) {
case _CitasHoyResumen():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CitasHoyResumen value)?  $default,){
final _that = this;
switch (_that) {
case _CitasHoyResumen() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int total,  Map<String, int> porEstado)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CitasHoyResumen() when $default != null:
return $default(_that.total,_that.porEstado);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int total,  Map<String, int> porEstado)  $default,) {final _that = this;
switch (_that) {
case _CitasHoyResumen():
return $default(_that.total,_that.porEstado);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int total,  Map<String, int> porEstado)?  $default,) {final _that = this;
switch (_that) {
case _CitasHoyResumen() when $default != null:
return $default(_that.total,_that.porEstado);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CitasHoyResumen implements CitasHoyResumen {
  const _CitasHoyResumen({required this.total,  Map<String, int> porEstado = const <String, int>{}}): _porEstado = porEstado;
  factory _CitasHoyResumen.fromJson(Map<String, dynamic> json) => _$CitasHoyResumenFromJson(json);

@override final  int total;
 final  Map<String, int> _porEstado;
@override@JsonKey() Map<String, int> get porEstado {
  if (_porEstado is EqualUnmodifiableMapView) return _porEstado;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_porEstado);
}


/// Create a copy of CitasHoyResumen
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CitasHoyResumenCopyWith<_CitasHoyResumen> get copyWith => __$CitasHoyResumenCopyWithImpl<_CitasHoyResumen>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CitasHoyResumenToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CitasHoyResumen&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other.porEstado, _porEstado));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,total,const DeepCollectionEquality().hash(_porEstado));
}

@override
String toString() {
    return 'CitasHoyResumen(total: $total, porEstado: $porEstado)';
}


}

/// @nodoc
abstract mixin class _$CitasHoyResumenCopyWith<$Res> implements $CitasHoyResumenCopyWith<$Res> {
  factory _$CitasHoyResumenCopyWith(_CitasHoyResumen value, $Res Function(_CitasHoyResumen) _then) = __$CitasHoyResumenCopyWithImpl;
@override @useResult
$Res call({
 int total, Map<String, int> porEstado
});




}
/// @nodoc
class __$CitasHoyResumenCopyWithImpl<$Res>
    implements _$CitasHoyResumenCopyWith<$Res> {
  __$CitasHoyResumenCopyWithImpl(this._self, this._then);

  final _CitasHoyResumen _self;
  final $Res Function(_CitasHoyResumen) _then;

/// Create a copy of CitasHoyResumen
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? total = null,Object? porEstado = null,}) {
  return _then(_CitasHoyResumen(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,porEstado: null == porEstado ? _self._porEstado : porEstado // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}


}


/// @nodoc
mixin _$OcupacionResumen {

 int get minutosDisponibles; int get minutosReservados; double get porcentaje;
/// Create a copy of OcupacionResumen
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OcupacionResumenCopyWith<OcupacionResumen> get copyWith => _$OcupacionResumenCopyWithImpl<OcupacionResumen>(this as OcupacionResumen, _$identity);

  /// Serializes this OcupacionResumen to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OcupacionResumen;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OcupacionResumen&&(identical(other.minutosDisponibles, _this.minutosDisponibles) || other.minutosDisponibles == _this.minutosDisponibles)&&(identical(other.minutosReservados, _this.minutosReservados) || other.minutosReservados == _this.minutosReservados)&&(identical(other.porcentaje, _this.porcentaje) || other.porcentaje == _this.porcentaje));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OcupacionResumen;
  return Object.hash(runtimeType,_this.minutosDisponibles,_this.minutosReservados,_this.porcentaje);
}

@override
String toString() {
  final _this = this as OcupacionResumen;
  return 'OcupacionResumen(minutosDisponibles: ${_this.minutosDisponibles}, minutosReservados: ${_this.minutosReservados}, porcentaje: ${_this.porcentaje})';
}


}

/// @nodoc
abstract mixin class $OcupacionResumenCopyWith<$Res>  {
  factory $OcupacionResumenCopyWith(OcupacionResumen value, $Res Function(OcupacionResumen) _then) = _$OcupacionResumenCopyWithImpl;
@useResult
$Res call({
 int minutosDisponibles, int minutosReservados, double porcentaje
});




}
/// @nodoc
class _$OcupacionResumenCopyWithImpl<$Res>
    implements $OcupacionResumenCopyWith<$Res> {
  _$OcupacionResumenCopyWithImpl(this._self, this._then);

  final OcupacionResumen _self;
  final $Res Function(OcupacionResumen) _then;

/// Create a copy of OcupacionResumen
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? minutosDisponibles = null,Object? minutosReservados = null,Object? porcentaje = null,}) {
  return _then(OcupacionResumen(
minutosDisponibles: null == minutosDisponibles ? _self.minutosDisponibles : minutosDisponibles // ignore: cast_nullable_to_non_nullable
as int,minutosReservados: null == minutosReservados ? _self.minutosReservados : minutosReservados // ignore: cast_nullable_to_non_nullable
as int,porcentaje: null == porcentaje ? _self.porcentaje : porcentaje // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [OcupacionResumen].
extension OcupacionResumenPatterns on OcupacionResumen {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OcupacionResumen value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OcupacionResumen() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OcupacionResumen value)  $default,){
final _that = this;
switch (_that) {
case _OcupacionResumen():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OcupacionResumen value)?  $default,){
final _that = this;
switch (_that) {
case _OcupacionResumen() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int minutosDisponibles,  int minutosReservados,  double porcentaje)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OcupacionResumen() when $default != null:
return $default(_that.minutosDisponibles,_that.minutosReservados,_that.porcentaje);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int minutosDisponibles,  int minutosReservados,  double porcentaje)  $default,) {final _that = this;
switch (_that) {
case _OcupacionResumen():
return $default(_that.minutosDisponibles,_that.minutosReservados,_that.porcentaje);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int minutosDisponibles,  int minutosReservados,  double porcentaje)?  $default,) {final _that = this;
switch (_that) {
case _OcupacionResumen() when $default != null:
return $default(_that.minutosDisponibles,_that.minutosReservados,_that.porcentaje);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OcupacionResumen implements OcupacionResumen {
  const _OcupacionResumen({required this.minutosDisponibles, required this.minutosReservados, required this.porcentaje});
  factory _OcupacionResumen.fromJson(Map<String, dynamic> json) => _$OcupacionResumenFromJson(json);

@override final  int minutosDisponibles;
@override final  int minutosReservados;
@override final  double porcentaje;

/// Create a copy of OcupacionResumen
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OcupacionResumenCopyWith<_OcupacionResumen> get copyWith => __$OcupacionResumenCopyWithImpl<_OcupacionResumen>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OcupacionResumenToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OcupacionResumen&&(identical(other.minutosDisponibles, minutosDisponibles) || other.minutosDisponibles == minutosDisponibles)&&(identical(other.minutosReservados, minutosReservados) || other.minutosReservados == minutosReservados)&&(identical(other.porcentaje, porcentaje) || other.porcentaje == porcentaje));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,minutosDisponibles,minutosReservados,porcentaje);
}

@override
String toString() {
    return 'OcupacionResumen(minutosDisponibles: $minutosDisponibles, minutosReservados: $minutosReservados, porcentaje: $porcentaje)';
}


}

/// @nodoc
abstract mixin class _$OcupacionResumenCopyWith<$Res> implements $OcupacionResumenCopyWith<$Res> {
  factory _$OcupacionResumenCopyWith(_OcupacionResumen value, $Res Function(_OcupacionResumen) _then) = __$OcupacionResumenCopyWithImpl;
@override @useResult
$Res call({
 int minutosDisponibles, int minutosReservados, double porcentaje
});




}
/// @nodoc
class __$OcupacionResumenCopyWithImpl<$Res>
    implements _$OcupacionResumenCopyWith<$Res> {
  __$OcupacionResumenCopyWithImpl(this._self, this._then);

  final _OcupacionResumen _self;
  final $Res Function(_OcupacionResumen) _then;

/// Create a copy of OcupacionResumen
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? minutosDisponibles = null,Object? minutosReservados = null,Object? porcentaje = null,}) {
  return _then(_OcupacionResumen(
minutosDisponibles: null == minutosDisponibles ? _self.minutosDisponibles : minutosDisponibles // ignore: cast_nullable_to_non_nullable
as int,minutosReservados: null == minutosReservados ? _self.minutosReservados : minutosReservados // ignore: cast_nullable_to_non_nullable
as int,porcentaje: null == porcentaje ? _self.porcentaje : porcentaje // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$NoShowResumen {

 int get completadas; int get noShows; double get tasa;
/// Create a copy of NoShowResumen
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoShowResumenCopyWith<NoShowResumen> get copyWith => _$NoShowResumenCopyWithImpl<NoShowResumen>(this as NoShowResumen, _$identity);

  /// Serializes this NoShowResumen to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NoShowResumen;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoShowResumen&&(identical(other.completadas, _this.completadas) || other.completadas == _this.completadas)&&(identical(other.noShows, _this.noShows) || other.noShows == _this.noShows)&&(identical(other.tasa, _this.tasa) || other.tasa == _this.tasa));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NoShowResumen;
  return Object.hash(runtimeType,_this.completadas,_this.noShows,_this.tasa);
}

@override
String toString() {
  final _this = this as NoShowResumen;
  return 'NoShowResumen(completadas: ${_this.completadas}, noShows: ${_this.noShows}, tasa: ${_this.tasa})';
}


}

/// @nodoc
abstract mixin class $NoShowResumenCopyWith<$Res>  {
  factory $NoShowResumenCopyWith(NoShowResumen value, $Res Function(NoShowResumen) _then) = _$NoShowResumenCopyWithImpl;
@useResult
$Res call({
 int completadas, int noShows, double tasa
});




}
/// @nodoc
class _$NoShowResumenCopyWithImpl<$Res>
    implements $NoShowResumenCopyWith<$Res> {
  _$NoShowResumenCopyWithImpl(this._self, this._then);

  final NoShowResumen _self;
  final $Res Function(NoShowResumen) _then;

/// Create a copy of NoShowResumen
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? completadas = null,Object? noShows = null,Object? tasa = null,}) {
  return _then(NoShowResumen(
completadas: null == completadas ? _self.completadas : completadas // ignore: cast_nullable_to_non_nullable
as int,noShows: null == noShows ? _self.noShows : noShows // ignore: cast_nullable_to_non_nullable
as int,tasa: null == tasa ? _self.tasa : tasa // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [NoShowResumen].
extension NoShowResumenPatterns on NoShowResumen {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoShowResumen value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoShowResumen() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoShowResumen value)  $default,){
final _that = this;
switch (_that) {
case _NoShowResumen():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoShowResumen value)?  $default,){
final _that = this;
switch (_that) {
case _NoShowResumen() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int completadas,  int noShows,  double tasa)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoShowResumen() when $default != null:
return $default(_that.completadas,_that.noShows,_that.tasa);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int completadas,  int noShows,  double tasa)  $default,) {final _that = this;
switch (_that) {
case _NoShowResumen():
return $default(_that.completadas,_that.noShows,_that.tasa);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int completadas,  int noShows,  double tasa)?  $default,) {final _that = this;
switch (_that) {
case _NoShowResumen() when $default != null:
return $default(_that.completadas,_that.noShows,_that.tasa);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoShowResumen implements NoShowResumen {
  const _NoShowResumen({required this.completadas, required this.noShows, required this.tasa});
  factory _NoShowResumen.fromJson(Map<String, dynamic> json) => _$NoShowResumenFromJson(json);

@override final  int completadas;
@override final  int noShows;
@override final  double tasa;

/// Create a copy of NoShowResumen
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoShowResumenCopyWith<_NoShowResumen> get copyWith => __$NoShowResumenCopyWithImpl<_NoShowResumen>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoShowResumenToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoShowResumen&&(identical(other.completadas, completadas) || other.completadas == completadas)&&(identical(other.noShows, noShows) || other.noShows == noShows)&&(identical(other.tasa, tasa) || other.tasa == tasa));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,completadas,noShows,tasa);
}

@override
String toString() {
    return 'NoShowResumen(completadas: $completadas, noShows: $noShows, tasa: $tasa)';
}


}

/// @nodoc
abstract mixin class _$NoShowResumenCopyWith<$Res> implements $NoShowResumenCopyWith<$Res> {
  factory _$NoShowResumenCopyWith(_NoShowResumen value, $Res Function(_NoShowResumen) _then) = __$NoShowResumenCopyWithImpl;
@override @useResult
$Res call({
 int completadas, int noShows, double tasa
});




}
/// @nodoc
class __$NoShowResumenCopyWithImpl<$Res>
    implements _$NoShowResumenCopyWith<$Res> {
  __$NoShowResumenCopyWithImpl(this._self, this._then);

  final _NoShowResumen _self;
  final $Res Function(_NoShowResumen) _then;

/// Create a copy of NoShowResumen
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? completadas = null,Object? noShows = null,Object? tasa = null,}) {
  return _then(_NoShowResumen(
completadas: null == completadas ? _self.completadas : completadas // ignore: cast_nullable_to_non_nullable
as int,noShows: null == noShows ? _self.noShows : noShows // ignore: cast_nullable_to_non_nullable
as int,tasa: null == tasa ? _self.tasa : tasa // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$IngresosResumen {

 double get hoy; double get mes;
/// Create a copy of IngresosResumen
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IngresosResumenCopyWith<IngresosResumen> get copyWith => _$IngresosResumenCopyWithImpl<IngresosResumen>(this as IngresosResumen, _$identity);

  /// Serializes this IngresosResumen to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as IngresosResumen;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IngresosResumen&&(identical(other.hoy, _this.hoy) || other.hoy == _this.hoy)&&(identical(other.mes, _this.mes) || other.mes == _this.mes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as IngresosResumen;
  return Object.hash(runtimeType,_this.hoy,_this.mes);
}

@override
String toString() {
  final _this = this as IngresosResumen;
  return 'IngresosResumen(hoy: ${_this.hoy}, mes: ${_this.mes})';
}


}

/// @nodoc
abstract mixin class $IngresosResumenCopyWith<$Res>  {
  factory $IngresosResumenCopyWith(IngresosResumen value, $Res Function(IngresosResumen) _then) = _$IngresosResumenCopyWithImpl;
@useResult
$Res call({
 double hoy, double mes
});




}
/// @nodoc
class _$IngresosResumenCopyWithImpl<$Res>
    implements $IngresosResumenCopyWith<$Res> {
  _$IngresosResumenCopyWithImpl(this._self, this._then);

  final IngresosResumen _self;
  final $Res Function(IngresosResumen) _then;

/// Create a copy of IngresosResumen
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hoy = null,Object? mes = null,}) {
  return _then(IngresosResumen(
hoy: null == hoy ? _self.hoy : hoy // ignore: cast_nullable_to_non_nullable
as double,mes: null == mes ? _self.mes : mes // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [IngresosResumen].
extension IngresosResumenPatterns on IngresosResumen {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IngresosResumen value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IngresosResumen() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IngresosResumen value)  $default,){
final _that = this;
switch (_that) {
case _IngresosResumen():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IngresosResumen value)?  $default,){
final _that = this;
switch (_that) {
case _IngresosResumen() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double hoy,  double mes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IngresosResumen() when $default != null:
return $default(_that.hoy,_that.mes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double hoy,  double mes)  $default,) {final _that = this;
switch (_that) {
case _IngresosResumen():
return $default(_that.hoy,_that.mes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double hoy,  double mes)?  $default,) {final _that = this;
switch (_that) {
case _IngresosResumen() when $default != null:
return $default(_that.hoy,_that.mes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IngresosResumen implements IngresosResumen {
  const _IngresosResumen({required this.hoy, required this.mes});
  factory _IngresosResumen.fromJson(Map<String, dynamic> json) => _$IngresosResumenFromJson(json);

@override final  double hoy;
@override final  double mes;

/// Create a copy of IngresosResumen
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IngresosResumenCopyWith<_IngresosResumen> get copyWith => __$IngresosResumenCopyWithImpl<_IngresosResumen>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IngresosResumenToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IngresosResumen&&(identical(other.hoy, hoy) || other.hoy == hoy)&&(identical(other.mes, mes) || other.mes == mes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,hoy,mes);
}

@override
String toString() {
    return 'IngresosResumen(hoy: $hoy, mes: $mes)';
}


}

/// @nodoc
abstract mixin class _$IngresosResumenCopyWith<$Res> implements $IngresosResumenCopyWith<$Res> {
  factory _$IngresosResumenCopyWith(_IngresosResumen value, $Res Function(_IngresosResumen) _then) = __$IngresosResumenCopyWithImpl;
@override @useResult
$Res call({
 double hoy, double mes
});




}
/// @nodoc
class __$IngresosResumenCopyWithImpl<$Res>
    implements _$IngresosResumenCopyWith<$Res> {
  __$IngresosResumenCopyWithImpl(this._self, this._then);

  final _IngresosResumen _self;
  final $Res Function(_IngresosResumen) _then;

/// Create a copy of IngresosResumen
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hoy = null,Object? mes = null,}) {
  return _then(_IngresosResumen(
hoy: null == hoy ? _self.hoy : hoy // ignore: cast_nullable_to_non_nullable
as double,mes: null == mes ? _self.mes : mes // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$ReservasCanalResumen {

@JsonKey(name: 'PORTAL') int get portal;@JsonKey(name: 'RECEPCION') int get recepcion; double get porcentajePortal;
/// Create a copy of ReservasCanalResumen
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReservasCanalResumenCopyWith<ReservasCanalResumen> get copyWith => _$ReservasCanalResumenCopyWithImpl<ReservasCanalResumen>(this as ReservasCanalResumen, _$identity);

  /// Serializes this ReservasCanalResumen to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReservasCanalResumen;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReservasCanalResumen&&(identical(other.portal, _this.portal) || other.portal == _this.portal)&&(identical(other.recepcion, _this.recepcion) || other.recepcion == _this.recepcion)&&(identical(other.porcentajePortal, _this.porcentajePortal) || other.porcentajePortal == _this.porcentajePortal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReservasCanalResumen;
  return Object.hash(runtimeType,_this.portal,_this.recepcion,_this.porcentajePortal);
}

@override
String toString() {
  final _this = this as ReservasCanalResumen;
  return 'ReservasCanalResumen(portal: ${_this.portal}, recepcion: ${_this.recepcion}, porcentajePortal: ${_this.porcentajePortal})';
}


}

/// @nodoc
abstract mixin class $ReservasCanalResumenCopyWith<$Res>  {
  factory $ReservasCanalResumenCopyWith(ReservasCanalResumen value, $Res Function(ReservasCanalResumen) _then) = _$ReservasCanalResumenCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'PORTAL') int portal,@JsonKey(name: 'RECEPCION') int recepcion, double porcentajePortal
});




}
/// @nodoc
class _$ReservasCanalResumenCopyWithImpl<$Res>
    implements $ReservasCanalResumenCopyWith<$Res> {
  _$ReservasCanalResumenCopyWithImpl(this._self, this._then);

  final ReservasCanalResumen _self;
  final $Res Function(ReservasCanalResumen) _then;

/// Create a copy of ReservasCanalResumen
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? portal = null,Object? recepcion = null,Object? porcentajePortal = null,}) {
  return _then(ReservasCanalResumen(
portal: null == portal ? _self.portal : portal // ignore: cast_nullable_to_non_nullable
as int,recepcion: null == recepcion ? _self.recepcion : recepcion // ignore: cast_nullable_to_non_nullable
as int,porcentajePortal: null == porcentajePortal ? _self.porcentajePortal : porcentajePortal // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ReservasCanalResumen].
extension ReservasCanalResumenPatterns on ReservasCanalResumen {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReservasCanalResumen value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReservasCanalResumen() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReservasCanalResumen value)  $default,){
final _that = this;
switch (_that) {
case _ReservasCanalResumen():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReservasCanalResumen value)?  $default,){
final _that = this;
switch (_that) {
case _ReservasCanalResumen() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'PORTAL')  int portal, @JsonKey(name: 'RECEPCION')  int recepcion,  double porcentajePortal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReservasCanalResumen() when $default != null:
return $default(_that.portal,_that.recepcion,_that.porcentajePortal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'PORTAL')  int portal, @JsonKey(name: 'RECEPCION')  int recepcion,  double porcentajePortal)  $default,) {final _that = this;
switch (_that) {
case _ReservasCanalResumen():
return $default(_that.portal,_that.recepcion,_that.porcentajePortal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'PORTAL')  int portal, @JsonKey(name: 'RECEPCION')  int recepcion,  double porcentajePortal)?  $default,) {final _that = this;
switch (_that) {
case _ReservasCanalResumen() when $default != null:
return $default(_that.portal,_that.recepcion,_that.porcentajePortal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReservasCanalResumen implements ReservasCanalResumen {
  const _ReservasCanalResumen({@JsonKey(name: 'PORTAL') this.portal = 0, @JsonKey(name: 'RECEPCION') this.recepcion = 0, this.porcentajePortal = 0});
  factory _ReservasCanalResumen.fromJson(Map<String, dynamic> json) => _$ReservasCanalResumenFromJson(json);

@override@JsonKey(name: 'PORTAL') final  int portal;
@override@JsonKey(name: 'RECEPCION') final  int recepcion;
@override@JsonKey() final  double porcentajePortal;

/// Create a copy of ReservasCanalResumen
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReservasCanalResumenCopyWith<_ReservasCanalResumen> get copyWith => __$ReservasCanalResumenCopyWithImpl<_ReservasCanalResumen>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReservasCanalResumenToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReservasCanalResumen&&(identical(other.portal, portal) || other.portal == portal)&&(identical(other.recepcion, recepcion) || other.recepcion == recepcion)&&(identical(other.porcentajePortal, porcentajePortal) || other.porcentajePortal == porcentajePortal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,portal,recepcion,porcentajePortal);
}

@override
String toString() {
    return 'ReservasCanalResumen(portal: $portal, recepcion: $recepcion, porcentajePortal: $porcentajePortal)';
}


}

/// @nodoc
abstract mixin class _$ReservasCanalResumenCopyWith<$Res> implements $ReservasCanalResumenCopyWith<$Res> {
  factory _$ReservasCanalResumenCopyWith(_ReservasCanalResumen value, $Res Function(_ReservasCanalResumen) _then) = __$ReservasCanalResumenCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'PORTAL') int portal,@JsonKey(name: 'RECEPCION') int recepcion, double porcentajePortal
});




}
/// @nodoc
class __$ReservasCanalResumenCopyWithImpl<$Res>
    implements _$ReservasCanalResumenCopyWith<$Res> {
  __$ReservasCanalResumenCopyWithImpl(this._self, this._then);

  final _ReservasCanalResumen _self;
  final $Res Function(_ReservasCanalResumen) _then;

/// Create a copy of ReservasCanalResumen
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? portal = null,Object? recepcion = null,Object? porcentajePortal = null,}) {
  return _then(_ReservasCanalResumen(
portal: null == portal ? _self.portal : portal // ignore: cast_nullable_to_non_nullable
as int,recepcion: null == recepcion ? _self.recepcion : recepcion // ignore: cast_nullable_to_non_nullable
as int,porcentajePortal: null == porcentajePortal ? _self.porcentajePortal : porcentajePortal // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$AlertasResumen {

 List<PacienteInasistenciaAlert> get pacientesConInasistencias; int get ausenciasPorAprobar; int get pagosRechazadosHoy; int get retencionesPendientes;
/// Create a copy of AlertasResumen
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlertasResumenCopyWith<AlertasResumen> get copyWith => _$AlertasResumenCopyWithImpl<AlertasResumen>(this as AlertasResumen, _$identity);

  /// Serializes this AlertasResumen to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AlertasResumen;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AlertasResumen&&const DeepCollectionEquality().equals(other.pacientesConInasistencias, _this.pacientesConInasistencias)&&(identical(other.ausenciasPorAprobar, _this.ausenciasPorAprobar) || other.ausenciasPorAprobar == _this.ausenciasPorAprobar)&&(identical(other.pagosRechazadosHoy, _this.pagosRechazadosHoy) || other.pagosRechazadosHoy == _this.pagosRechazadosHoy)&&(identical(other.retencionesPendientes, _this.retencionesPendientes) || other.retencionesPendientes == _this.retencionesPendientes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AlertasResumen;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.pacientesConInasistencias),_this.ausenciasPorAprobar,_this.pagosRechazadosHoy,_this.retencionesPendientes);
}

@override
String toString() {
  final _this = this as AlertasResumen;
  return 'AlertasResumen(pacientesConInasistencias: ${_this.pacientesConInasistencias}, ausenciasPorAprobar: ${_this.ausenciasPorAprobar}, pagosRechazadosHoy: ${_this.pagosRechazadosHoy}, retencionesPendientes: ${_this.retencionesPendientes})';
}


}

/// @nodoc
abstract mixin class $AlertasResumenCopyWith<$Res>  {
  factory $AlertasResumenCopyWith(AlertasResumen value, $Res Function(AlertasResumen) _then) = _$AlertasResumenCopyWithImpl;
@useResult
$Res call({
 List<PacienteInasistenciaAlert> pacientesConInasistencias, int ausenciasPorAprobar, int pagosRechazadosHoy, int retencionesPendientes
});




}
/// @nodoc
class _$AlertasResumenCopyWithImpl<$Res>
    implements $AlertasResumenCopyWith<$Res> {
  _$AlertasResumenCopyWithImpl(this._self, this._then);

  final AlertasResumen _self;
  final $Res Function(AlertasResumen) _then;

/// Create a copy of AlertasResumen
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pacientesConInasistencias = null,Object? ausenciasPorAprobar = null,Object? pagosRechazadosHoy = null,Object? retencionesPendientes = null,}) {
  return _then(AlertasResumen(
pacientesConInasistencias: null == pacientesConInasistencias ? _self.pacientesConInasistencias : pacientesConInasistencias // ignore: cast_nullable_to_non_nullable
as List<PacienteInasistenciaAlert>,ausenciasPorAprobar: null == ausenciasPorAprobar ? _self.ausenciasPorAprobar : ausenciasPorAprobar // ignore: cast_nullable_to_non_nullable
as int,pagosRechazadosHoy: null == pagosRechazadosHoy ? _self.pagosRechazadosHoy : pagosRechazadosHoy // ignore: cast_nullable_to_non_nullable
as int,retencionesPendientes: null == retencionesPendientes ? _self.retencionesPendientes : retencionesPendientes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AlertasResumen].
extension AlertasResumenPatterns on AlertasResumen {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AlertasResumen value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AlertasResumen() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AlertasResumen value)  $default,){
final _that = this;
switch (_that) {
case _AlertasResumen():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AlertasResumen value)?  $default,){
final _that = this;
switch (_that) {
case _AlertasResumen() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<PacienteInasistenciaAlert> pacientesConInasistencias,  int ausenciasPorAprobar,  int pagosRechazadosHoy,  int retencionesPendientes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AlertasResumen() when $default != null:
return $default(_that.pacientesConInasistencias,_that.ausenciasPorAprobar,_that.pagosRechazadosHoy,_that.retencionesPendientes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<PacienteInasistenciaAlert> pacientesConInasistencias,  int ausenciasPorAprobar,  int pagosRechazadosHoy,  int retencionesPendientes)  $default,) {final _that = this;
switch (_that) {
case _AlertasResumen():
return $default(_that.pacientesConInasistencias,_that.ausenciasPorAprobar,_that.pagosRechazadosHoy,_that.retencionesPendientes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<PacienteInasistenciaAlert> pacientesConInasistencias,  int ausenciasPorAprobar,  int pagosRechazadosHoy,  int retencionesPendientes)?  $default,) {final _that = this;
switch (_that) {
case _AlertasResumen() when $default != null:
return $default(_that.pacientesConInasistencias,_that.ausenciasPorAprobar,_that.pagosRechazadosHoy,_that.retencionesPendientes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AlertasResumen implements AlertasResumen {
  const _AlertasResumen({ List<PacienteInasistenciaAlert> pacientesConInasistencias = const <PacienteInasistenciaAlert>[], this.ausenciasPorAprobar = 0, this.pagosRechazadosHoy = 0, this.retencionesPendientes = 0}): _pacientesConInasistencias = pacientesConInasistencias;
  factory _AlertasResumen.fromJson(Map<String, dynamic> json) => _$AlertasResumenFromJson(json);

 final  List<PacienteInasistenciaAlert> _pacientesConInasistencias;
@override@JsonKey() List<PacienteInasistenciaAlert> get pacientesConInasistencias {
  if (_pacientesConInasistencias is EqualUnmodifiableListView) return _pacientesConInasistencias;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pacientesConInasistencias);
}

@override@JsonKey() final  int ausenciasPorAprobar;
@override@JsonKey() final  int pagosRechazadosHoy;
@override@JsonKey() final  int retencionesPendientes;

/// Create a copy of AlertasResumen
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlertasResumenCopyWith<_AlertasResumen> get copyWith => __$AlertasResumenCopyWithImpl<_AlertasResumen>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AlertasResumenToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AlertasResumen&&const DeepCollectionEquality().equals(other.pacientesConInasistencias, _pacientesConInasistencias)&&(identical(other.ausenciasPorAprobar, ausenciasPorAprobar) || other.ausenciasPorAprobar == ausenciasPorAprobar)&&(identical(other.pagosRechazadosHoy, pagosRechazadosHoy) || other.pagosRechazadosHoy == pagosRechazadosHoy)&&(identical(other.retencionesPendientes, retencionesPendientes) || other.retencionesPendientes == retencionesPendientes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_pacientesConInasistencias),ausenciasPorAprobar,pagosRechazadosHoy,retencionesPendientes);
}

@override
String toString() {
    return 'AlertasResumen(pacientesConInasistencias: $pacientesConInasistencias, ausenciasPorAprobar: $ausenciasPorAprobar, pagosRechazadosHoy: $pagosRechazadosHoy, retencionesPendientes: $retencionesPendientes)';
}


}

/// @nodoc
abstract mixin class _$AlertasResumenCopyWith<$Res> implements $AlertasResumenCopyWith<$Res> {
  factory _$AlertasResumenCopyWith(_AlertasResumen value, $Res Function(_AlertasResumen) _then) = __$AlertasResumenCopyWithImpl;
@override @useResult
$Res call({
 List<PacienteInasistenciaAlert> pacientesConInasistencias, int ausenciasPorAprobar, int pagosRechazadosHoy, int retencionesPendientes
});




}
/// @nodoc
class __$AlertasResumenCopyWithImpl<$Res>
    implements _$AlertasResumenCopyWith<$Res> {
  __$AlertasResumenCopyWithImpl(this._self, this._then);

  final _AlertasResumen _self;
  final $Res Function(_AlertasResumen) _then;

/// Create a copy of AlertasResumen
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pacientesConInasistencias = null,Object? ausenciasPorAprobar = null,Object? pagosRechazadosHoy = null,Object? retencionesPendientes = null,}) {
  return _then(_AlertasResumen(
pacientesConInasistencias: null == pacientesConInasistencias ? _self._pacientesConInasistencias : pacientesConInasistencias // ignore: cast_nullable_to_non_nullable
as List<PacienteInasistenciaAlert>,ausenciasPorAprobar: null == ausenciasPorAprobar ? _self.ausenciasPorAprobar : ausenciasPorAprobar // ignore: cast_nullable_to_non_nullable
as int,pagosRechazadosHoy: null == pagosRechazadosHoy ? _self.pagosRechazadosHoy : pagosRechazadosHoy // ignore: cast_nullable_to_non_nullable
as int,retencionesPendientes: null == retencionesPendientes ? _self.retencionesPendientes : retencionesPendientes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$PacienteInasistenciaAlert {

 int get pacienteId; int get noShows;
/// Create a copy of PacienteInasistenciaAlert
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PacienteInasistenciaAlertCopyWith<PacienteInasistenciaAlert> get copyWith => _$PacienteInasistenciaAlertCopyWithImpl<PacienteInasistenciaAlert>(this as PacienteInasistenciaAlert, _$identity);

  /// Serializes this PacienteInasistenciaAlert to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PacienteInasistenciaAlert;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PacienteInasistenciaAlert&&(identical(other.pacienteId, _this.pacienteId) || other.pacienteId == _this.pacienteId)&&(identical(other.noShows, _this.noShows) || other.noShows == _this.noShows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PacienteInasistenciaAlert;
  return Object.hash(runtimeType,_this.pacienteId,_this.noShows);
}

@override
String toString() {
  final _this = this as PacienteInasistenciaAlert;
  return 'PacienteInasistenciaAlert(pacienteId: ${_this.pacienteId}, noShows: ${_this.noShows})';
}


}

/// @nodoc
abstract mixin class $PacienteInasistenciaAlertCopyWith<$Res>  {
  factory $PacienteInasistenciaAlertCopyWith(PacienteInasistenciaAlert value, $Res Function(PacienteInasistenciaAlert) _then) = _$PacienteInasistenciaAlertCopyWithImpl;
@useResult
$Res call({
 int pacienteId, int noShows
});




}
/// @nodoc
class _$PacienteInasistenciaAlertCopyWithImpl<$Res>
    implements $PacienteInasistenciaAlertCopyWith<$Res> {
  _$PacienteInasistenciaAlertCopyWithImpl(this._self, this._then);

  final PacienteInasistenciaAlert _self;
  final $Res Function(PacienteInasistenciaAlert) _then;

/// Create a copy of PacienteInasistenciaAlert
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pacienteId = null,Object? noShows = null,}) {
  return _then(PacienteInasistenciaAlert(
pacienteId: null == pacienteId ? _self.pacienteId : pacienteId // ignore: cast_nullable_to_non_nullable
as int,noShows: null == noShows ? _self.noShows : noShows // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PacienteInasistenciaAlert].
extension PacienteInasistenciaAlertPatterns on PacienteInasistenciaAlert {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PacienteInasistenciaAlert value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PacienteInasistenciaAlert() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PacienteInasistenciaAlert value)  $default,){
final _that = this;
switch (_that) {
case _PacienteInasistenciaAlert():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PacienteInasistenciaAlert value)?  $default,){
final _that = this;
switch (_that) {
case _PacienteInasistenciaAlert() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int pacienteId,  int noShows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PacienteInasistenciaAlert() when $default != null:
return $default(_that.pacienteId,_that.noShows);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int pacienteId,  int noShows)  $default,) {final _that = this;
switch (_that) {
case _PacienteInasistenciaAlert():
return $default(_that.pacienteId,_that.noShows);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int pacienteId,  int noShows)?  $default,) {final _that = this;
switch (_that) {
case _PacienteInasistenciaAlert() when $default != null:
return $default(_that.pacienteId,_that.noShows);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PacienteInasistenciaAlert implements PacienteInasistenciaAlert {
  const _PacienteInasistenciaAlert({required this.pacienteId, required this.noShows});
  factory _PacienteInasistenciaAlert.fromJson(Map<String, dynamic> json) => _$PacienteInasistenciaAlertFromJson(json);

@override final  int pacienteId;
@override final  int noShows;

/// Create a copy of PacienteInasistenciaAlert
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PacienteInasistenciaAlertCopyWith<_PacienteInasistenciaAlert> get copyWith => __$PacienteInasistenciaAlertCopyWithImpl<_PacienteInasistenciaAlert>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PacienteInasistenciaAlertToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PacienteInasistenciaAlert&&(identical(other.pacienteId, pacienteId) || other.pacienteId == pacienteId)&&(identical(other.noShows, noShows) || other.noShows == noShows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,pacienteId,noShows);
}

@override
String toString() {
    return 'PacienteInasistenciaAlert(pacienteId: $pacienteId, noShows: $noShows)';
}


}

/// @nodoc
abstract mixin class _$PacienteInasistenciaAlertCopyWith<$Res> implements $PacienteInasistenciaAlertCopyWith<$Res> {
  factory _$PacienteInasistenciaAlertCopyWith(_PacienteInasistenciaAlert value, $Res Function(_PacienteInasistenciaAlert) _then) = __$PacienteInasistenciaAlertCopyWithImpl;
@override @useResult
$Res call({
 int pacienteId, int noShows
});




}
/// @nodoc
class __$PacienteInasistenciaAlertCopyWithImpl<$Res>
    implements _$PacienteInasistenciaAlertCopyWith<$Res> {
  __$PacienteInasistenciaAlertCopyWithImpl(this._self, this._then);

  final _PacienteInasistenciaAlert _self;
  final $Res Function(_PacienteInasistenciaAlert) _then;

/// Create a copy of PacienteInasistenciaAlert
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pacienteId = null,Object? noShows = null,}) {
  return _then(_PacienteInasistenciaAlert(
pacienteId: null == pacienteId ? _self.pacienteId : pacienteId // ignore: cast_nullable_to_non_nullable
as int,noShows: null == noShows ? _self.noShows : noShows // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
