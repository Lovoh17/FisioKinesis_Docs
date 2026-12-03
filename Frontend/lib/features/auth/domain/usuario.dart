import 'package:freezed_annotation/freezed_annotation.dart';

import 'rol.dart';

part 'usuario.freezed.dart';
part 'usuario.g.dart';

@freezed
abstract class Usuario with _$Usuario {
  const Usuario._();

  const factory Usuario({
    required int id,
    required String email,
    required String nombre,
    @Default(<String>[]) List<String> roles,
    int? fisioterapeutaId,
    int? pacienteId,
    @Default(true) bool activo,
  }) = _Usuario;

  factory Usuario.fromJson(Map<String, dynamic> json) => _$UsuarioFromJson(json);

  bool tieneRol(Rol rol) => roles.contains(rol.codigo);

  bool get esAdmin => tieneRol(Rol.admin);
  bool get esRecepcion => tieneRol(Rol.recepcion);
  bool get esFisio => tieneRol(Rol.fisioterapeuta);
  bool get esPaciente => tieneRol(Rol.paciente);
  bool get esPersonalClinica => esAdmin || esRecepcion;
  bool get esClinica => esPersonalClinica || esFisio;

  /// Ruta inicial según rol (Pantallas.md).
  String get rutaInicial {
    if (esPersonalClinica || esFisio) return '/dashboard';
    return '/portal/citas';
  }
}
