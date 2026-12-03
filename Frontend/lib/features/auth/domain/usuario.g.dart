// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'usuario.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Usuario _$UsuarioFromJson(Map<String, dynamic> json) => _Usuario(
  id: (json['id'] as num).toInt(),
  email: json['email'] as String,
  nombre: json['nombre'] as String,
  roles:
      (json['roles'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  fisioterapeutaId: (json['fisioterapeutaId'] as num?)?.toInt(),
  pacienteId: (json['pacienteId'] as num?)?.toInt(),
  activo: json['activo'] as bool? ?? true,
);

Map<String, dynamic> _$UsuarioToJson(_Usuario instance) => <String, dynamic>{
  'id': instance.id,
  'email': instance.email,
  'nombre': instance.nombre,
  'roles': instance.roles,
  'fisioterapeutaId': instance.fisioterapeutaId,
  'pacienteId': instance.pacienteId,
  'activo': instance.activo,
};
