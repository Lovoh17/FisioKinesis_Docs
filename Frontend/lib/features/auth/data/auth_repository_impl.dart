import '../domain/auth_repository.dart';
import '../domain/usuario.dart';
import 'auth_api.dart';
import 'token_storage.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required this._api,
    required this._storage,
  });

  final AuthApi _api;
  final TokenStorage _storage;

  @override
  Future<Usuario?> restaurarSesion() async {
    final access = await _storage.getAccessToken();
    final refresh = await _storage.getRefreshToken();
    if ((access == null || access.isEmpty) &&
        (refresh == null || refresh.isEmpty)) {
      return null;
    }
    try {
      final data = await _api.me();
      return Usuario.fromJson(data);
    } catch (_) {
      await _storage.clear();
      return null;
    }
  }

  @override
  Future<Usuario> login({
    required String email,
    required String password,
  }) async {
    final data = await _api.login(email, password);
    await _guardarTokens(data);
    return Usuario.fromJson(data['usuario'] as Map<String, dynamic>);
  }

  @override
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
  }) async {
    final payload = <String, dynamic>{
      'nombres': nombres,
      'apellidos': apellidos,
      'email': email,
      'password': password,
      'password_confirmation': passwordConfirmation,
      'telefono': telefono,
      if (fechaNacimiento != null && fechaNacimiento.isNotEmpty)
        'fechaNacimiento': fechaNacimiento,
      if (sexo != null && sexo.isNotEmpty) 'sexo': sexo,
      'aceptaPrivacidad': aceptaPrivacidad,
      'aceptaTerminos': aceptaTerminos,
    };
    final data = await _api.registro(payload);
    await _guardarTokens(data);
    return Usuario.fromJson(data['usuario'] as Map<String, dynamic>);
  }

  @override
  Future<void> logout() async {
    try {
      await _api.logout();
    } catch (_) {
      // Limpiamos localmente aunque el servidor ya haya expirado el token.
    } finally {
      await _storage.clear();
    }
  }

  Future<void> _guardarTokens(Map<String, dynamic> data) async {
    await _storage.saveTokens(
      accessToken: data['accessToken'] as String,
      refreshToken: data['refreshToken'] as String,
    );
  }
}
