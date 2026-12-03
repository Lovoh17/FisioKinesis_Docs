// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cita.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Cita {

 int get id; String get codigoReserva; String get estado; String? get color; String get inicio; String get fin; String? get bloqueoInicio; String? get bloqueoFin; String get modalidad; int? get consultorioId; int? get direccionId; int? get centroHospitalarioId; int? get servicioId; String get servicio; int get fisioterapeutaId; String get fisioterapeuta; bool get fisioElegido; int get pacienteId; String get paciente; int? get planId; String? get canalReserva; String? get reservaExpiraEn; int? get citaOrigenId; String? get notas; int get version; OrdenSaldo? get orden; List<CitaHistorialItem> get historial;
/// Create a copy of Cita
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CitaCopyWith<Cita> get copyWith => _$CitaCopyWithImpl<Cita>(this as Cita, _$identity);

  /// Serializes this Cita to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Cita;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Cita&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.codigoReserva, _this.codigoReserva) || other.codigoReserva == _this.codigoReserva)&&(identical(other.estado, _this.estado) || other.estado == _this.estado)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.inicio, _this.inicio) || other.inicio == _this.inicio)&&(identical(other.fin, _this.fin) || other.fin == _this.fin)&&(identical(other.bloqueoInicio, _this.bloqueoInicio) || other.bloqueoInicio == _this.bloqueoInicio)&&(identical(other.bloqueoFin, _this.bloqueoFin) || other.bloqueoFin == _this.bloqueoFin)&&(identical(other.modalidad, _this.modalidad) || other.modalidad == _this.modalidad)&&(identical(other.consultorioId, _this.consultorioId) || other.consultorioId == _this.consultorioId)&&(identical(other.direccionId, _this.direccionId) || other.direccionId == _this.direccionId)&&(identical(other.centroHospitalarioId, _this.centroHospitalarioId) || other.centroHospitalarioId == _this.centroHospitalarioId)&&(identical(other.servicioId, _this.servicioId) || other.servicioId == _this.servicioId)&&(identical(other.servicio, _this.servicio) || other.servicio == _this.servicio)&&(identical(other.fisioterapeutaId, _this.fisioterapeutaId) || other.fisioterapeutaId == _this.fisioterapeutaId)&&(identical(other.fisioterapeuta, _this.fisioterapeuta) || other.fisioterapeuta == _this.fisioterapeuta)&&(identical(other.fisioElegido, _this.fisioElegido) || other.fisioElegido == _this.fisioElegido)&&(identical(other.pacienteId, _this.pacienteId) || other.pacienteId == _this.pacienteId)&&(identical(other.paciente, _this.paciente) || other.paciente == _this.paciente)&&(identical(other.planId, _this.planId) || other.planId == _this.planId)&&(identical(other.canalReserva, _this.canalReserva) || other.canalReserva == _this.canalReserva)&&(identical(other.reservaExpiraEn, _this.reservaExpiraEn) || other.reservaExpiraEn == _this.reservaExpiraEn)&&(identical(other.citaOrigenId, _this.citaOrigenId) || other.citaOrigenId == _this.citaOrigenId)&&(identical(other.notas, _this.notas) || other.notas == _this.notas)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.orden, _this.orden) || other.orden == _this.orden)&&const DeepCollectionEquality().equals(other.historial, _this.historial));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Cita;
  return Object.hashAll([runtimeType,_this.id,_this.codigoReserva,_this.estado,_this.color,_this.inicio,_this.fin,_this.bloqueoInicio,_this.bloqueoFin,_this.modalidad,_this.consultorioId,_this.direccionId,_this.centroHospitalarioId,_this.servicioId,_this.servicio,_this.fisioterapeutaId,_this.fisioterapeuta,_this.fisioElegido,_this.pacienteId,_this.paciente,_this.planId,_this.canalReserva,_this.reservaExpiraEn,_this.citaOrigenId,_this.notas,_this.version,_this.orden,const DeepCollectionEquality().hash(_this.historial)]);
}

@override
String toString() {
  final _this = this as Cita;
  return 'Cita(id: ${_this.id}, codigoReserva: ${_this.codigoReserva}, estado: ${_this.estado}, color: ${_this.color}, inicio: ${_this.inicio}, fin: ${_this.fin}, bloqueoInicio: ${_this.bloqueoInicio}, bloqueoFin: ${_this.bloqueoFin}, modalidad: ${_this.modalidad}, consultorioId: ${_this.consultorioId}, direccionId: ${_this.direccionId}, centroHospitalarioId: ${_this.centroHospitalarioId}, servicioId: ${_this.servicioId}, servicio: ${_this.servicio}, fisioterapeutaId: ${_this.fisioterapeutaId}, fisioterapeuta: ${_this.fisioterapeuta}, fisioElegido: ${_this.fisioElegido}, pacienteId: ${_this.pacienteId}, paciente: ${_this.paciente}, planId: ${_this.planId}, canalReserva: ${_this.canalReserva}, reservaExpiraEn: ${_this.reservaExpiraEn}, citaOrigenId: ${_this.citaOrigenId}, notas: ${_this.notas}, version: ${_this.version}, orden: ${_this.orden}, historial: ${_this.historial})';
}


}

/// @nodoc
abstract mixin class $CitaCopyWith<$Res>  {
  factory $CitaCopyWith(Cita value, $Res Function(Cita) _then) = _$CitaCopyWithImpl;
@useResult
$Res call({
 int id, String codigoReserva, String estado, String? color, String inicio, String fin, String? bloqueoInicio, String? bloqueoFin, String modalidad, int? consultorioId, int? direccionId, int? centroHospitalarioId, int? servicioId, String servicio, int fisioterapeutaId, String fisioterapeuta, bool fisioElegido, int pacienteId, String paciente, int? planId, String? canalReserva, String? reservaExpiraEn, int? citaOrigenId, String? notas, int version, OrdenSaldo? orden, List<CitaHistorialItem> historial
});


$OrdenSaldoCopyWith<$Res>? get orden;

}
/// @nodoc
class _$CitaCopyWithImpl<$Res>
    implements $CitaCopyWith<$Res> {
  _$CitaCopyWithImpl(this._self, this._then);

  final Cita _self;
  final $Res Function(Cita) _then;

/// Create a copy of Cita
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? codigoReserva = null,Object? estado = null,Object? color = freezed,Object? inicio = null,Object? fin = null,Object? bloqueoInicio = freezed,Object? bloqueoFin = freezed,Object? modalidad = null,Object? consultorioId = freezed,Object? direccionId = freezed,Object? centroHospitalarioId = freezed,Object? servicioId = freezed,Object? servicio = null,Object? fisioterapeutaId = null,Object? fisioterapeuta = null,Object? fisioElegido = null,Object? pacienteId = null,Object? paciente = null,Object? planId = freezed,Object? canalReserva = freezed,Object? reservaExpiraEn = freezed,Object? citaOrigenId = freezed,Object? notas = freezed,Object? version = null,Object? orden = freezed,Object? historial = null,}) {
  return _then(Cita(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,codigoReserva: null == codigoReserva ? _self.codigoReserva : codigoReserva // ignore: cast_nullable_to_non_nullable
as String,estado: null == estado ? _self.estado : estado // ignore: cast_nullable_to_non_nullable
as String,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,inicio: null == inicio ? _self.inicio : inicio // ignore: cast_nullable_to_non_nullable
as String,fin: null == fin ? _self.fin : fin // ignore: cast_nullable_to_non_nullable
as String,bloqueoInicio: freezed == bloqueoInicio ? _self.bloqueoInicio : bloqueoInicio // ignore: cast_nullable_to_non_nullable
as String?,bloqueoFin: freezed == bloqueoFin ? _self.bloqueoFin : bloqueoFin // ignore: cast_nullable_to_non_nullable
as String?,modalidad: null == modalidad ? _self.modalidad : modalidad // ignore: cast_nullable_to_non_nullable
as String,consultorioId: freezed == consultorioId ? _self.consultorioId : consultorioId // ignore: cast_nullable_to_non_nullable
as int?,direccionId: freezed == direccionId ? _self.direccionId : direccionId // ignore: cast_nullable_to_non_nullable
as int?,centroHospitalarioId: freezed == centroHospitalarioId ? _self.centroHospitalarioId : centroHospitalarioId // ignore: cast_nullable_to_non_nullable
as int?,servicioId: freezed == servicioId ? _self.servicioId : servicioId // ignore: cast_nullable_to_non_nullable
as int?,servicio: null == servicio ? _self.servicio : servicio // ignore: cast_nullable_to_non_nullable
as String,fisioterapeutaId: null == fisioterapeutaId ? _self.fisioterapeutaId : fisioterapeutaId // ignore: cast_nullable_to_non_nullable
as int,fisioterapeuta: null == fisioterapeuta ? _self.fisioterapeuta : fisioterapeuta // ignore: cast_nullable_to_non_nullable
as String,fisioElegido: null == fisioElegido ? _self.fisioElegido : fisioElegido // ignore: cast_nullable_to_non_nullable
as bool,pacienteId: null == pacienteId ? _self.pacienteId : pacienteId // ignore: cast_nullable_to_non_nullable
as int,paciente: null == paciente ? _self.paciente : paciente // ignore: cast_nullable_to_non_nullable
as String,planId: freezed == planId ? _self.planId : planId // ignore: cast_nullable_to_non_nullable
as int?,canalReserva: freezed == canalReserva ? _self.canalReserva : canalReserva // ignore: cast_nullable_to_non_nullable
as String?,reservaExpiraEn: freezed == reservaExpiraEn ? _self.reservaExpiraEn : reservaExpiraEn // ignore: cast_nullable_to_non_nullable
as String?,citaOrigenId: freezed == citaOrigenId ? _self.citaOrigenId : citaOrigenId // ignore: cast_nullable_to_non_nullable
as int?,notas: freezed == notas ? _self.notas : notas // ignore: cast_nullable_to_non_nullable
as String?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,orden: freezed == orden ? _self.orden : orden // ignore: cast_nullable_to_non_nullable
as OrdenSaldo?,historial: null == historial ? _self.historial : historial // ignore: cast_nullable_to_non_nullable
as List<CitaHistorialItem>,
  ));
}
/// Create a copy of Cita
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrdenSaldoCopyWith<$Res>? get orden {
    if (_self.orden == null) {
    return null;
  }

  return $OrdenSaldoCopyWith<$Res>(_self.orden!, (value) {
    return _then(_self.copyWith(orden: value));
  });
}
}


/// Adds pattern-matching-related methods to [Cita].
extension CitaPatterns on Cita {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Cita value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Cita() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Cita value)  $default,){
final _that = this;
switch (_that) {
case _Cita():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Cita value)?  $default,){
final _that = this;
switch (_that) {
case _Cita() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String codigoReserva,  String estado,  String? color,  String inicio,  String fin,  String? bloqueoInicio,  String? bloqueoFin,  String modalidad,  int? consultorioId,  int? direccionId,  int? centroHospitalarioId,  int? servicioId,  String servicio,  int fisioterapeutaId,  String fisioterapeuta,  bool fisioElegido,  int pacienteId,  String paciente,  int? planId,  String? canalReserva,  String? reservaExpiraEn,  int? citaOrigenId,  String? notas,  int version,  OrdenSaldo? orden,  List<CitaHistorialItem> historial)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Cita() when $default != null:
return $default(_that.id,_that.codigoReserva,_that.estado,_that.color,_that.inicio,_that.fin,_that.bloqueoInicio,_that.bloqueoFin,_that.modalidad,_that.consultorioId,_that.direccionId,_that.centroHospitalarioId,_that.servicioId,_that.servicio,_that.fisioterapeutaId,_that.fisioterapeuta,_that.fisioElegido,_that.pacienteId,_that.paciente,_that.planId,_that.canalReserva,_that.reservaExpiraEn,_that.citaOrigenId,_that.notas,_that.version,_that.orden,_that.historial);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String codigoReserva,  String estado,  String? color,  String inicio,  String fin,  String? bloqueoInicio,  String? bloqueoFin,  String modalidad,  int? consultorioId,  int? direccionId,  int? centroHospitalarioId,  int? servicioId,  String servicio,  int fisioterapeutaId,  String fisioterapeuta,  bool fisioElegido,  int pacienteId,  String paciente,  int? planId,  String? canalReserva,  String? reservaExpiraEn,  int? citaOrigenId,  String? notas,  int version,  OrdenSaldo? orden,  List<CitaHistorialItem> historial)  $default,) {final _that = this;
switch (_that) {
case _Cita():
return $default(_that.id,_that.codigoReserva,_that.estado,_that.color,_that.inicio,_that.fin,_that.bloqueoInicio,_that.bloqueoFin,_that.modalidad,_that.consultorioId,_that.direccionId,_that.centroHospitalarioId,_that.servicioId,_that.servicio,_that.fisioterapeutaId,_that.fisioterapeuta,_that.fisioElegido,_that.pacienteId,_that.paciente,_that.planId,_that.canalReserva,_that.reservaExpiraEn,_that.citaOrigenId,_that.notas,_that.version,_that.orden,_that.historial);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String codigoReserva,  String estado,  String? color,  String inicio,  String fin,  String? bloqueoInicio,  String? bloqueoFin,  String modalidad,  int? consultorioId,  int? direccionId,  int? centroHospitalarioId,  int? servicioId,  String servicio,  int fisioterapeutaId,  String fisioterapeuta,  bool fisioElegido,  int pacienteId,  String paciente,  int? planId,  String? canalReserva,  String? reservaExpiraEn,  int? citaOrigenId,  String? notas,  int version,  OrdenSaldo? orden,  List<CitaHistorialItem> historial)?  $default,) {final _that = this;
switch (_that) {
case _Cita() when $default != null:
return $default(_that.id,_that.codigoReserva,_that.estado,_that.color,_that.inicio,_that.fin,_that.bloqueoInicio,_that.bloqueoFin,_that.modalidad,_that.consultorioId,_that.direccionId,_that.centroHospitalarioId,_that.servicioId,_that.servicio,_that.fisioterapeutaId,_that.fisioterapeuta,_that.fisioElegido,_that.pacienteId,_that.paciente,_that.planId,_that.canalReserva,_that.reservaExpiraEn,_that.citaOrigenId,_that.notas,_that.version,_that.orden,_that.historial);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Cita implements Cita {
  const _Cita({required this.id, required this.codigoReserva, required this.estado, this.color, required this.inicio, required this.fin, this.bloqueoInicio, this.bloqueoFin, required this.modalidad, this.consultorioId, this.direccionId, this.centroHospitalarioId, this.servicioId, required this.servicio, required this.fisioterapeutaId, required this.fisioterapeuta, this.fisioElegido = false, required this.pacienteId, required this.paciente, this.planId, this.canalReserva, this.reservaExpiraEn, this.citaOrigenId, this.notas, this.version = 1, this.orden,  List<CitaHistorialItem> historial = const <CitaHistorialItem>[]}): _historial = historial;
  factory _Cita.fromJson(Map<String, dynamic> json) => _$CitaFromJson(json);

@override final  int id;
@override final  String codigoReserva;
@override final  String estado;
@override final  String? color;
@override final  String inicio;
@override final  String fin;
@override final  String? bloqueoInicio;
@override final  String? bloqueoFin;
@override final  String modalidad;
@override final  int? consultorioId;
@override final  int? direccionId;
@override final  int? centroHospitalarioId;
@override final  int? servicioId;
@override final  String servicio;
@override final  int fisioterapeutaId;
@override final  String fisioterapeuta;
@override@JsonKey() final  bool fisioElegido;
@override final  int pacienteId;
@override final  String paciente;
@override final  int? planId;
@override final  String? canalReserva;
@override final  String? reservaExpiraEn;
@override final  int? citaOrigenId;
@override final  String? notas;
@override@JsonKey() final  int version;
@override final  OrdenSaldo? orden;
 final  List<CitaHistorialItem> _historial;
@override@JsonKey() List<CitaHistorialItem> get historial {
  if (_historial is EqualUnmodifiableListView) return _historial;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_historial);
}


/// Create a copy of Cita
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CitaCopyWith<_Cita> get copyWith => __$CitaCopyWithImpl<_Cita>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CitaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Cita&&(identical(other.id, id) || other.id == id)&&(identical(other.codigoReserva, codigoReserva) || other.codigoReserva == codigoReserva)&&(identical(other.estado, estado) || other.estado == estado)&&(identical(other.color, color) || other.color == color)&&(identical(other.inicio, inicio) || other.inicio == inicio)&&(identical(other.fin, fin) || other.fin == fin)&&(identical(other.bloqueoInicio, bloqueoInicio) || other.bloqueoInicio == bloqueoInicio)&&(identical(other.bloqueoFin, bloqueoFin) || other.bloqueoFin == bloqueoFin)&&(identical(other.modalidad, modalidad) || other.modalidad == modalidad)&&(identical(other.consultorioId, consultorioId) || other.consultorioId == consultorioId)&&(identical(other.direccionId, direccionId) || other.direccionId == direccionId)&&(identical(other.centroHospitalarioId, centroHospitalarioId) || other.centroHospitalarioId == centroHospitalarioId)&&(identical(other.servicioId, servicioId) || other.servicioId == servicioId)&&(identical(other.servicio, servicio) || other.servicio == servicio)&&(identical(other.fisioterapeutaId, fisioterapeutaId) || other.fisioterapeutaId == fisioterapeutaId)&&(identical(other.fisioterapeuta, fisioterapeuta) || other.fisioterapeuta == fisioterapeuta)&&(identical(other.fisioElegido, fisioElegido) || other.fisioElegido == fisioElegido)&&(identical(other.pacienteId, pacienteId) || other.pacienteId == pacienteId)&&(identical(other.paciente, paciente) || other.paciente == paciente)&&(identical(other.planId, planId) || other.planId == planId)&&(identical(other.canalReserva, canalReserva) || other.canalReserva == canalReserva)&&(identical(other.reservaExpiraEn, reservaExpiraEn) || other.reservaExpiraEn == reservaExpiraEn)&&(identical(other.citaOrigenId, citaOrigenId) || other.citaOrigenId == citaOrigenId)&&(identical(other.notas, notas) || other.notas == notas)&&(identical(other.version, version) || other.version == version)&&(identical(other.orden, orden) || other.orden == orden)&&const DeepCollectionEquality().equals(other.historial, _historial));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,codigoReserva,estado,color,inicio,fin,bloqueoInicio,bloqueoFin,modalidad,consultorioId,direccionId,centroHospitalarioId,servicioId,servicio,fisioterapeutaId,fisioterapeuta,fisioElegido,pacienteId,paciente,planId,canalReserva,reservaExpiraEn,citaOrigenId,notas,version,orden,const DeepCollectionEquality().hash(_historial)]);
}

@override
String toString() {
    return 'Cita(id: $id, codigoReserva: $codigoReserva, estado: $estado, color: $color, inicio: $inicio, fin: $fin, bloqueoInicio: $bloqueoInicio, bloqueoFin: $bloqueoFin, modalidad: $modalidad, consultorioId: $consultorioId, direccionId: $direccionId, centroHospitalarioId: $centroHospitalarioId, servicioId: $servicioId, servicio: $servicio, fisioterapeutaId: $fisioterapeutaId, fisioterapeuta: $fisioterapeuta, fisioElegido: $fisioElegido, pacienteId: $pacienteId, paciente: $paciente, planId: $planId, canalReserva: $canalReserva, reservaExpiraEn: $reservaExpiraEn, citaOrigenId: $citaOrigenId, notas: $notas, version: $version, orden: $orden, historial: $historial)';
}


}

/// @nodoc
abstract mixin class _$CitaCopyWith<$Res> implements $CitaCopyWith<$Res> {
  factory _$CitaCopyWith(_Cita value, $Res Function(_Cita) _then) = __$CitaCopyWithImpl;
@override @useResult
$Res call({
 int id, String codigoReserva, String estado, String? color, String inicio, String fin, String? bloqueoInicio, String? bloqueoFin, String modalidad, int? consultorioId, int? direccionId, int? centroHospitalarioId, int? servicioId, String servicio, int fisioterapeutaId, String fisioterapeuta, bool fisioElegido, int pacienteId, String paciente, int? planId, String? canalReserva, String? reservaExpiraEn, int? citaOrigenId, String? notas, int version, OrdenSaldo? orden, List<CitaHistorialItem> historial
});


@override $OrdenSaldoCopyWith<$Res>? get orden;

}
/// @nodoc
class __$CitaCopyWithImpl<$Res>
    implements _$CitaCopyWith<$Res> {
  __$CitaCopyWithImpl(this._self, this._then);

  final _Cita _self;
  final $Res Function(_Cita) _then;

/// Create a copy of Cita
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? codigoReserva = null,Object? estado = null,Object? color = freezed,Object? inicio = null,Object? fin = null,Object? bloqueoInicio = freezed,Object? bloqueoFin = freezed,Object? modalidad = null,Object? consultorioId = freezed,Object? direccionId = freezed,Object? centroHospitalarioId = freezed,Object? servicioId = freezed,Object? servicio = null,Object? fisioterapeutaId = null,Object? fisioterapeuta = null,Object? fisioElegido = null,Object? pacienteId = null,Object? paciente = null,Object? planId = freezed,Object? canalReserva = freezed,Object? reservaExpiraEn = freezed,Object? citaOrigenId = freezed,Object? notas = freezed,Object? version = null,Object? orden = freezed,Object? historial = null,}) {
  return _then(_Cita(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,codigoReserva: null == codigoReserva ? _self.codigoReserva : codigoReserva // ignore: cast_nullable_to_non_nullable
as String,estado: null == estado ? _self.estado : estado // ignore: cast_nullable_to_non_nullable
as String,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,inicio: null == inicio ? _self.inicio : inicio // ignore: cast_nullable_to_non_nullable
as String,fin: null == fin ? _self.fin : fin // ignore: cast_nullable_to_non_nullable
as String,bloqueoInicio: freezed == bloqueoInicio ? _self.bloqueoInicio : bloqueoInicio // ignore: cast_nullable_to_non_nullable
as String?,bloqueoFin: freezed == bloqueoFin ? _self.bloqueoFin : bloqueoFin // ignore: cast_nullable_to_non_nullable
as String?,modalidad: null == modalidad ? _self.modalidad : modalidad // ignore: cast_nullable_to_non_nullable
as String,consultorioId: freezed == consultorioId ? _self.consultorioId : consultorioId // ignore: cast_nullable_to_non_nullable
as int?,direccionId: freezed == direccionId ? _self.direccionId : direccionId // ignore: cast_nullable_to_non_nullable
as int?,centroHospitalarioId: freezed == centroHospitalarioId ? _self.centroHospitalarioId : centroHospitalarioId // ignore: cast_nullable_to_non_nullable
as int?,servicioId: freezed == servicioId ? _self.servicioId : servicioId // ignore: cast_nullable_to_non_nullable
as int?,servicio: null == servicio ? _self.servicio : servicio // ignore: cast_nullable_to_non_nullable
as String,fisioterapeutaId: null == fisioterapeutaId ? _self.fisioterapeutaId : fisioterapeutaId // ignore: cast_nullable_to_non_nullable
as int,fisioterapeuta: null == fisioterapeuta ? _self.fisioterapeuta : fisioterapeuta // ignore: cast_nullable_to_non_nullable
as String,fisioElegido: null == fisioElegido ? _self.fisioElegido : fisioElegido // ignore: cast_nullable_to_non_nullable
as bool,pacienteId: null == pacienteId ? _self.pacienteId : pacienteId // ignore: cast_nullable_to_non_nullable
as int,paciente: null == paciente ? _self.paciente : paciente // ignore: cast_nullable_to_non_nullable
as String,planId: freezed == planId ? _self.planId : planId // ignore: cast_nullable_to_non_nullable
as int?,canalReserva: freezed == canalReserva ? _self.canalReserva : canalReserva // ignore: cast_nullable_to_non_nullable
as String?,reservaExpiraEn: freezed == reservaExpiraEn ? _self.reservaExpiraEn : reservaExpiraEn // ignore: cast_nullable_to_non_nullable
as String?,citaOrigenId: freezed == citaOrigenId ? _self.citaOrigenId : citaOrigenId // ignore: cast_nullable_to_non_nullable
as int?,notas: freezed == notas ? _self.notas : notas // ignore: cast_nullable_to_non_nullable
as String?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,orden: freezed == orden ? _self.orden : orden // ignore: cast_nullable_to_non_nullable
as OrdenSaldo?,historial: null == historial ? _self._historial : historial // ignore: cast_nullable_to_non_nullable
as List<CitaHistorialItem>,
  ));
}

/// Create a copy of Cita
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrdenSaldoCopyWith<$Res>? get orden {
    if (_self.orden == null) {
    return null;
  }

  return $OrdenSaldoCopyWith<$Res>(_self.orden!, (value) {
    return _then(_self.copyWith(orden: value));
  });
}
}


/// @nodoc
mixin _$CitaHistorialItem {

 String? get de; String get a; String? get comentario; int? get usuarioId; String? get fecha;
/// Create a copy of CitaHistorialItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CitaHistorialItemCopyWith<CitaHistorialItem> get copyWith => _$CitaHistorialItemCopyWithImpl<CitaHistorialItem>(this as CitaHistorialItem, _$identity);

  /// Serializes this CitaHistorialItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CitaHistorialItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CitaHistorialItem&&(identical(other.de, _this.de) || other.de == _this.de)&&(identical(other.a, _this.a) || other.a == _this.a)&&(identical(other.comentario, _this.comentario) || other.comentario == _this.comentario)&&(identical(other.usuarioId, _this.usuarioId) || other.usuarioId == _this.usuarioId)&&(identical(other.fecha, _this.fecha) || other.fecha == _this.fecha));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CitaHistorialItem;
  return Object.hash(runtimeType,_this.de,_this.a,_this.comentario,_this.usuarioId,_this.fecha);
}

@override
String toString() {
  final _this = this as CitaHistorialItem;
  return 'CitaHistorialItem(de: ${_this.de}, a: ${_this.a}, comentario: ${_this.comentario}, usuarioId: ${_this.usuarioId}, fecha: ${_this.fecha})';
}


}

/// @nodoc
abstract mixin class $CitaHistorialItemCopyWith<$Res>  {
  factory $CitaHistorialItemCopyWith(CitaHistorialItem value, $Res Function(CitaHistorialItem) _then) = _$CitaHistorialItemCopyWithImpl;
@useResult
$Res call({
 String? de, String a, String? comentario, int? usuarioId, String? fecha
});




}
/// @nodoc
class _$CitaHistorialItemCopyWithImpl<$Res>
    implements $CitaHistorialItemCopyWith<$Res> {
  _$CitaHistorialItemCopyWithImpl(this._self, this._then);

  final CitaHistorialItem _self;
  final $Res Function(CitaHistorialItem) _then;

/// Create a copy of CitaHistorialItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? de = freezed,Object? a = null,Object? comentario = freezed,Object? usuarioId = freezed,Object? fecha = freezed,}) {
  return _then(CitaHistorialItem(
de: freezed == de ? _self.de : de // ignore: cast_nullable_to_non_nullable
as String?,a: null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as String,comentario: freezed == comentario ? _self.comentario : comentario // ignore: cast_nullable_to_non_nullable
as String?,usuarioId: freezed == usuarioId ? _self.usuarioId : usuarioId // ignore: cast_nullable_to_non_nullable
as int?,fecha: freezed == fecha ? _self.fecha : fecha // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CitaHistorialItem].
extension CitaHistorialItemPatterns on CitaHistorialItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CitaHistorialItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CitaHistorialItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CitaHistorialItem value)  $default,){
final _that = this;
switch (_that) {
case _CitaHistorialItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CitaHistorialItem value)?  $default,){
final _that = this;
switch (_that) {
case _CitaHistorialItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? de,  String a,  String? comentario,  int? usuarioId,  String? fecha)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CitaHistorialItem() when $default != null:
return $default(_that.de,_that.a,_that.comentario,_that.usuarioId,_that.fecha);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? de,  String a,  String? comentario,  int? usuarioId,  String? fecha)  $default,) {final _that = this;
switch (_that) {
case _CitaHistorialItem():
return $default(_that.de,_that.a,_that.comentario,_that.usuarioId,_that.fecha);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? de,  String a,  String? comentario,  int? usuarioId,  String? fecha)?  $default,) {final _that = this;
switch (_that) {
case _CitaHistorialItem() when $default != null:
return $default(_that.de,_that.a,_that.comentario,_that.usuarioId,_that.fecha);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CitaHistorialItem implements CitaHistorialItem {
  const _CitaHistorialItem({this.de, required this.a, this.comentario, this.usuarioId, this.fecha});
  factory _CitaHistorialItem.fromJson(Map<String, dynamic> json) => _$CitaHistorialItemFromJson(json);

@override final  String? de;
@override final  String a;
@override final  String? comentario;
@override final  int? usuarioId;
@override final  String? fecha;

/// Create a copy of CitaHistorialItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CitaHistorialItemCopyWith<_CitaHistorialItem> get copyWith => __$CitaHistorialItemCopyWithImpl<_CitaHistorialItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CitaHistorialItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CitaHistorialItem&&(identical(other.de, de) || other.de == de)&&(identical(other.a, a) || other.a == a)&&(identical(other.comentario, comentario) || other.comentario == comentario)&&(identical(other.usuarioId, usuarioId) || other.usuarioId == usuarioId)&&(identical(other.fecha, fecha) || other.fecha == fecha));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,de,a,comentario,usuarioId,fecha);
}

@override
String toString() {
    return 'CitaHistorialItem(de: $de, a: $a, comentario: $comentario, usuarioId: $usuarioId, fecha: $fecha)';
}


}

/// @nodoc
abstract mixin class _$CitaHistorialItemCopyWith<$Res> implements $CitaHistorialItemCopyWith<$Res> {
  factory _$CitaHistorialItemCopyWith(_CitaHistorialItem value, $Res Function(_CitaHistorialItem) _then) = __$CitaHistorialItemCopyWithImpl;
@override @useResult
$Res call({
 String? de, String a, String? comentario, int? usuarioId, String? fecha
});




}
/// @nodoc
class __$CitaHistorialItemCopyWithImpl<$Res>
    implements _$CitaHistorialItemCopyWith<$Res> {
  __$CitaHistorialItemCopyWithImpl(this._self, this._then);

  final _CitaHistorialItem _self;
  final $Res Function(_CitaHistorialItem) _then;

/// Create a copy of CitaHistorialItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? de = freezed,Object? a = null,Object? comentario = freezed,Object? usuarioId = freezed,Object? fecha = freezed,}) {
  return _then(_CitaHistorialItem(
de: freezed == de ? _self.de : de // ignore: cast_nullable_to_non_nullable
as String?,a: null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as String,comentario: freezed == comentario ? _self.comentario : comentario // ignore: cast_nullable_to_non_nullable
as String?,usuarioId: freezed == usuarioId ? _self.usuarioId : usuarioId // ignore: cast_nullable_to_non_nullable
as int?,fecha: freezed == fecha ? _self.fecha : fecha // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$HorarioLibreSlot {

 int? get fisioterapeutaId; String get inicio; String get fin; int? get consultorioId; List<int> get fisioterapeutasIds;
/// Create a copy of HorarioLibreSlot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HorarioLibreSlotCopyWith<HorarioLibreSlot> get copyWith => _$HorarioLibreSlotCopyWithImpl<HorarioLibreSlot>(this as HorarioLibreSlot, _$identity);

  /// Serializes this HorarioLibreSlot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HorarioLibreSlot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HorarioLibreSlot&&(identical(other.fisioterapeutaId, _this.fisioterapeutaId) || other.fisioterapeutaId == _this.fisioterapeutaId)&&(identical(other.inicio, _this.inicio) || other.inicio == _this.inicio)&&(identical(other.fin, _this.fin) || other.fin == _this.fin)&&(identical(other.consultorioId, _this.consultorioId) || other.consultorioId == _this.consultorioId)&&const DeepCollectionEquality().equals(other.fisioterapeutasIds, _this.fisioterapeutasIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HorarioLibreSlot;
  return Object.hash(runtimeType,_this.fisioterapeutaId,_this.inicio,_this.fin,_this.consultorioId,const DeepCollectionEquality().hash(_this.fisioterapeutasIds));
}

@override
String toString() {
  final _this = this as HorarioLibreSlot;
  return 'HorarioLibreSlot(fisioterapeutaId: ${_this.fisioterapeutaId}, inicio: ${_this.inicio}, fin: ${_this.fin}, consultorioId: ${_this.consultorioId}, fisioterapeutasIds: ${_this.fisioterapeutasIds})';
}


}

/// @nodoc
abstract mixin class $HorarioLibreSlotCopyWith<$Res>  {
  factory $HorarioLibreSlotCopyWith(HorarioLibreSlot value, $Res Function(HorarioLibreSlot) _then) = _$HorarioLibreSlotCopyWithImpl;
@useResult
$Res call({
 int? fisioterapeutaId, String inicio, String fin, int? consultorioId, List<int> fisioterapeutasIds
});




}
/// @nodoc
class _$HorarioLibreSlotCopyWithImpl<$Res>
    implements $HorarioLibreSlotCopyWith<$Res> {
  _$HorarioLibreSlotCopyWithImpl(this._self, this._then);

  final HorarioLibreSlot _self;
  final $Res Function(HorarioLibreSlot) _then;

/// Create a copy of HorarioLibreSlot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fisioterapeutaId = freezed,Object? inicio = null,Object? fin = null,Object? consultorioId = freezed,Object? fisioterapeutasIds = null,}) {
  return _then(HorarioLibreSlot(
fisioterapeutaId: freezed == fisioterapeutaId ? _self.fisioterapeutaId : fisioterapeutaId // ignore: cast_nullable_to_non_nullable
as int?,inicio: null == inicio ? _self.inicio : inicio // ignore: cast_nullable_to_non_nullable
as String,fin: null == fin ? _self.fin : fin // ignore: cast_nullable_to_non_nullable
as String,consultorioId: freezed == consultorioId ? _self.consultorioId : consultorioId // ignore: cast_nullable_to_non_nullable
as int?,fisioterapeutasIds: null == fisioterapeutasIds ? _self.fisioterapeutasIds : fisioterapeutasIds // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [HorarioLibreSlot].
extension HorarioLibreSlotPatterns on HorarioLibreSlot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HorarioLibreSlot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HorarioLibreSlot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HorarioLibreSlot value)  $default,){
final _that = this;
switch (_that) {
case _HorarioLibreSlot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HorarioLibreSlot value)?  $default,){
final _that = this;
switch (_that) {
case _HorarioLibreSlot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? fisioterapeutaId,  String inicio,  String fin,  int? consultorioId,  List<int> fisioterapeutasIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HorarioLibreSlot() when $default != null:
return $default(_that.fisioterapeutaId,_that.inicio,_that.fin,_that.consultorioId,_that.fisioterapeutasIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? fisioterapeutaId,  String inicio,  String fin,  int? consultorioId,  List<int> fisioterapeutasIds)  $default,) {final _that = this;
switch (_that) {
case _HorarioLibreSlot():
return $default(_that.fisioterapeutaId,_that.inicio,_that.fin,_that.consultorioId,_that.fisioterapeutasIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? fisioterapeutaId,  String inicio,  String fin,  int? consultorioId,  List<int> fisioterapeutasIds)?  $default,) {final _that = this;
switch (_that) {
case _HorarioLibreSlot() when $default != null:
return $default(_that.fisioterapeutaId,_that.inicio,_that.fin,_that.consultorioId,_that.fisioterapeutasIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HorarioLibreSlot implements HorarioLibreSlot {
  const _HorarioLibreSlot({this.fisioterapeutaId, required this.inicio, required this.fin, this.consultorioId,  List<int> fisioterapeutasIds = const <int>[]}): _fisioterapeutasIds = fisioterapeutasIds;
  factory _HorarioLibreSlot.fromJson(Map<String, dynamic> json) => _$HorarioLibreSlotFromJson(json);

@override final  int? fisioterapeutaId;
@override final  String inicio;
@override final  String fin;
@override final  int? consultorioId;
 final  List<int> _fisioterapeutasIds;
@override@JsonKey() List<int> get fisioterapeutasIds {
  if (_fisioterapeutasIds is EqualUnmodifiableListView) return _fisioterapeutasIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fisioterapeutasIds);
}


/// Create a copy of HorarioLibreSlot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HorarioLibreSlotCopyWith<_HorarioLibreSlot> get copyWith => __$HorarioLibreSlotCopyWithImpl<_HorarioLibreSlot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HorarioLibreSlotToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HorarioLibreSlot&&(identical(other.fisioterapeutaId, fisioterapeutaId) || other.fisioterapeutaId == fisioterapeutaId)&&(identical(other.inicio, inicio) || other.inicio == inicio)&&(identical(other.fin, fin) || other.fin == fin)&&(identical(other.consultorioId, consultorioId) || other.consultorioId == consultorioId)&&const DeepCollectionEquality().equals(other.fisioterapeutasIds, _fisioterapeutasIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,fisioterapeutaId,inicio,fin,consultorioId,const DeepCollectionEquality().hash(_fisioterapeutasIds));
}

@override
String toString() {
    return 'HorarioLibreSlot(fisioterapeutaId: $fisioterapeutaId, inicio: $inicio, fin: $fin, consultorioId: $consultorioId, fisioterapeutasIds: $fisioterapeutasIds)';
}


}

/// @nodoc
abstract mixin class _$HorarioLibreSlotCopyWith<$Res> implements $HorarioLibreSlotCopyWith<$Res> {
  factory _$HorarioLibreSlotCopyWith(_HorarioLibreSlot value, $Res Function(_HorarioLibreSlot) _then) = __$HorarioLibreSlotCopyWithImpl;
@override @useResult
$Res call({
 int? fisioterapeutaId, String inicio, String fin, int? consultorioId, List<int> fisioterapeutasIds
});




}
/// @nodoc
class __$HorarioLibreSlotCopyWithImpl<$Res>
    implements _$HorarioLibreSlotCopyWith<$Res> {
  __$HorarioLibreSlotCopyWithImpl(this._self, this._then);

  final _HorarioLibreSlot _self;
  final $Res Function(_HorarioLibreSlot) _then;

/// Create a copy of HorarioLibreSlot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fisioterapeutaId = freezed,Object? inicio = null,Object? fin = null,Object? consultorioId = freezed,Object? fisioterapeutasIds = null,}) {
  return _then(_HorarioLibreSlot(
fisioterapeutaId: freezed == fisioterapeutaId ? _self.fisioterapeutaId : fisioterapeutaId // ignore: cast_nullable_to_non_nullable
as int?,inicio: null == inicio ? _self.inicio : inicio // ignore: cast_nullable_to_non_nullable
as String,fin: null == fin ? _self.fin : fin // ignore: cast_nullable_to_non_nullable
as String,consultorioId: freezed == consultorioId ? _self.consultorioId : consultorioId // ignore: cast_nullable_to_non_nullable
as int?,fisioterapeutasIds: null == fisioterapeutasIds ? _self._fisioterapeutasIds : fisioterapeutasIds // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

// dart format on
