import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/dio_client.dart';
import '../data/auth_api.dart';
import '../data/auth_repository_impl.dart';
import '../domain/auth_repository.dart';
import '../domain/usuario.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(
    api: AuthApi(ref.watch(dioProvider)),
    storage: ref.watch(tokenStorageProvider),
  );
});

class AuthState {
  const AuthState({
    this.inicializado = false,
    this.usuario,
  });

  final bool inicializado;
  final Usuario? usuario;

  AuthState copyWith({
    bool? inicializado,
    Usuario? usuario,
    bool limpiarUsuario = false,
  }) {
    return AuthState(
      inicializado: inicializado ?? this.inicializado,
      usuario: limpiarUsuario ? null : (usuario ?? this.usuario),
    );
  }
}

class AuthController extends Notifier<AuthState> {
  @override
  AuthState build() {
    Future.microtask(inicializar);
    return const AuthState();
  }

  AuthRepository get _repo => ref.read(authRepositoryProvider);

  Future<void> inicializar() async {
    if (state.inicializado) return;
    final usuario = await _repo.restaurarSesion();
    state = AuthState(inicializado: true, usuario: usuario);
  }

  Future<void> login(String email, String password) async {
    final usuario = await _repo.login(email: email, password: password);
    state = AuthState(inicializado: true, usuario: usuario);
  }

  Future<void> registroPaciente({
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
    final usuario = await _repo.registroPaciente(
      nombres: nombres,
      apellidos: apellidos,
      email: email,
      password: password,
      passwordConfirmation: passwordConfirmation,
      telefono: telefono,
      fechaNacimiento: fechaNacimiento,
      sexo: sexo,
      aceptaPrivacidad: aceptaPrivacidad,
      aceptaTerminos: aceptaTerminos,
    );
    state = AuthState(inicializado: true, usuario: usuario);
  }

  Future<void> logout() async {
    await _repo.logout();
    state = const AuthState(inicializado: true, usuario: null);
  }

  void forzarExpiracion() {
    state = const AuthState(inicializado: true, usuario: null);
  }
}

final authControllerProvider =
    NotifierProvider<AuthController, AuthState>(AuthController.new);
