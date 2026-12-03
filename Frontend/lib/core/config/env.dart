/// Configuración de entorno.
abstract final class Env {
  /// Se puede forzar con `--dart-define=API_BASE_URL=...`.
  static const String _apiDefinida = String.fromEnvironment('API_BASE_URL');

  /// Puerto de la API cuando se deduce de la dirección de la página.
  static const String _apiPuerto = String.fromEnvironment('API_PORT', defaultValue: '8000');

  /// URL de la API. Si no se definió al compilar, se usa el mismo host desde el que se abrió
  /// la app (p. ej. http://192.168.1.88:5555 → http://192.168.1.88:8000/api/v1). Así la misma
  /// compilación sirve en la PC (localhost) y en cualquier dispositivo de la red local.
  static String get apiBaseUrl {
    if (_apiDefinida.isNotEmpty) return _apiDefinida;
    final base = Uri.base;
    final host = (base.host.isEmpty) ? 'localhost' : base.host;
    final esquema = base.scheme == 'https' ? 'https' : 'http';
    return '$esquema://$host:$_apiPuerto/api/v1';
  }

  static const String timeZone = 'America/Guatemala';
}
