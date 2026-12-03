import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/data/token_storage.dart';
import '../config/env.dart';
import 'api_exception.dart';
import 'auth_interceptor.dart';

final tokenStorageProvider = Provider<TokenStorage>((ref) => TokenStorage());

/// Puente ligero para notificar expiración de sesión sin ciclo de dependencias.
class SessionExpiryBus {
  void Function()? onExpired;
}

final sessionExpiryBusProvider =
    Provider<SessionExpiryBus>((ref) => SessionExpiryBus());

final dioProvider = Provider<Dio>((ref) {
  final tokenStorage = ref.watch(tokenStorageProvider);
  final expiryBus = ref.watch(sessionExpiryBusProvider);
  final baseOptions = BaseOptions(
    baseUrl: Env.apiBaseUrl,
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 20),
    headers: const {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    },
  );

  final dio = Dio(baseOptions);
  final refreshDio = Dio(baseOptions);

  dio.interceptors.add(
    AuthInterceptor(
      tokenStorage: tokenStorage,
      refreshDio: refreshDio,
      mainDio: dio,
      onSessionExpired: () => expiryBus.onExpired?.call(),
    ),
  );

  return dio;
});

/// Ejecuta una petición Dio y convierte cualquier DioException en [ApiException].
Future<T> guardApi<T>(Future<T> Function() fn) async {
  try {
    return await fn();
  } on DioException catch (e) {
    throw ApiException.fromDio(e);
  }
}
