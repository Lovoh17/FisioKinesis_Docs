import 'dart:async';

import 'package:dio/dio.dart';

import '../../features/auth/data/token_storage.dart';

/// Agrega `Authorization: Bearer` y rota el refresh token ante respuestas 401 (ADR-006).
class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this._tokenStorage,
    required this._refreshDio,
    required this._mainDio,
    this.onSessionExpired,
  });

  final TokenStorage _tokenStorage;
  final Dio _refreshDio;
  final Dio _mainDio;
  final void Function()? onSessionExpired;

  Completer<bool>? _refreshing;

  static const _publicAuthPaths = <String>{
    '/auth/login',
    '/auth/registro',
    '/auth/refresh',
    '/ping',
  };

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!_publicAuthPaths.contains(options.path)) {
      final token = await _tokenStorage.getAccessToken();
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final status = err.response?.statusCode;
    final path = err.requestOptions.path;
    final alreadyRetried = err.requestOptions.extra['_retried'] == true;

    if (status == 401 && !alreadyRetried && !_publicAuthPaths.contains(path)) {
      final refreshed = await _tryRefresh();
      if (refreshed) {
        final newAccess = await _tokenStorage.getAccessToken();
        final opts = err.requestOptions;
        opts.extra['_retried'] = true;
        opts.headers['Authorization'] = 'Bearer $newAccess';
        try {
          final response = await _mainDio.fetch<dynamic>(opts);
          return handler.resolve(response);
        } on DioException catch (retryErr) {
          return handler.next(retryErr);
        }
      } else {
        await _tokenStorage.clear();
        onSessionExpired?.call();
      }
    }
    handler.next(err);
  }

  Future<bool> _tryRefresh() async {
    if (_refreshing != null) {
      return _refreshing!.future;
    }
    final completer = Completer<bool>();
    _refreshing = completer;
    try {
      final refreshToken = await _tokenStorage.getRefreshToken();
      if (refreshToken == null || refreshToken.isEmpty) {
        completer.complete(false);
        return false;
      }
      final resp = await _refreshDio.post<Map<String, dynamic>>(
        '/auth/refresh',
        data: {'refreshToken': refreshToken},
      );
      final data = resp.data;
      if (data != null &&
          data['accessToken'] is String &&
          data['refreshToken'] is String) {
        await _tokenStorage.saveTokens(
          accessToken: data['accessToken'] as String,
          refreshToken: data['refreshToken'] as String,
        );
        completer.complete(true);
        return true;
      }
      completer.complete(false);
      return false;
    } catch (_) {
      completer.complete(false);
      return false;
    } finally {
      _refreshing = null;
    }
  }
}
