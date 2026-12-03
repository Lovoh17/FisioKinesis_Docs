import 'dart:async';

import 'package:flutter/foundation.dart' show kIsWeb, debugPrint;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Guarda el par de tokens (ADR-006).
///
/// - Caché en memoria: el interceptor lee el token en cada petición sin tocar el disco.
/// - Web: `shared_preferences` (localStorage). `flutter_secure_storage` en web cifra con una
///   llave propia que se pierde entre pestañas/reinicios; al fallar el descifrado la lectura
///   lanzaba o se colgaba y la app mostraba "Error inesperado de comunicación".
/// - Móvil: almacenamiento seguro del sistema (Keychain / Keystore).
/// - Cualquier error de lectura se trata como "sin sesión" en vez de romper la petición.
class TokenStorage {
  TokenStorage([FlutterSecureStorage? secure])
      : _secure = secure ?? const FlutterSecureStorage();

  final FlutterSecureStorage _secure;

  static const _kAccess = 'fisio_access_token';
  static const _kRefresh = 'fisio_refresh_token';
  static const _timeout = Duration(seconds: 3);

  String? _access;
  String? _refresh;
  Future<void>? _carga;

  Future<void> _cargar() => _carga ??= _leerDelDisco();

  Future<void> _leerDelDisco() async {
    try {
      if (kIsWeb) {
        final prefs = await SharedPreferences.getInstance().timeout(_timeout);
        _access = prefs.getString(_kAccess);
        _refresh = prefs.getString(_kRefresh);
      } else {
        _access = await _secure.read(key: _kAccess).timeout(_timeout);
        _refresh = await _secure.read(key: _kRefresh).timeout(_timeout);
      }
    } catch (e) {
      debugPrint('TokenStorage: no se pudo leer la sesión guardada ($e). Se inicia sin sesión.');
      _access = null;
      _refresh = null;
    }
  }

  Future<String?> getAccessToken() async {
    await _cargar();
    return _access;
  }

  Future<String?> getRefreshToken() async {
    await _cargar();
    return _refresh;
  }

  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    _access = accessToken;
    _refresh = refreshToken;
    _carga = Future.value();
    try {
      if (kIsWeb) {
        final prefs = await SharedPreferences.getInstance().timeout(_timeout);
        await prefs.setString(_kAccess, accessToken);
        await prefs.setString(_kRefresh, refreshToken);
      } else {
        await _secure.write(key: _kAccess, value: accessToken).timeout(_timeout);
        await _secure.write(key: _kRefresh, value: refreshToken).timeout(_timeout);
      }
    } catch (e) {
      // La sesión sigue viva en memoria; solo no sobrevivirá a recargar la página.
      debugPrint('TokenStorage: no se pudo persistir la sesión ($e).');
    }
  }

  Future<void> clear() async {
    _access = null;
    _refresh = null;
    _carga = Future.value();
    try {
      if (kIsWeb) {
        final prefs = await SharedPreferences.getInstance().timeout(_timeout);
        await prefs.remove(_kAccess);
        await prefs.remove(_kRefresh);
      } else {
        await _secure.delete(key: _kAccess).timeout(_timeout);
        await _secure.delete(key: _kRefresh).timeout(_timeout);
      }
    } catch (e) {
      debugPrint('TokenStorage: no se pudo borrar la sesión guardada ($e).');
    }
  }
}
