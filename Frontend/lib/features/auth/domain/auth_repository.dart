import '../domain/usuario.dart';

abstract class AuthRepository {
  Future<Usuario?> restaurarSesion();

  Future<Usuario> login({
    required String email,
    required String password,
  });

  Future<Usuario> registroPaciente({
    required String nombres,
    required String apellidos,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String telefono,
    String? fechaNacimiento,
    String? sexo,
    required bool aceptaPrivacidad,
    required bool aceptaTerminos,
  });

  Future<void> logout();
}
