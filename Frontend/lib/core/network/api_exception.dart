import 'package:dio/dio.dart';

/// Excepción tipada que mapea el contrato `{ error: { code, message, details } }` del backend.
class ApiException implements Exception {
  const ApiException({
    required this.code,
    required this.message,
    this.statusCode,
    this.details,
  });

  final String code;
  final String message;
  final int? statusCode;
  final dynamic details;

  factory ApiException.fromDio(DioException e) {
    final response = e.response;
    final status = response?.statusCode;
    final data = response?.data;

    if (data is Map<String, dynamic>) {
      final err = data['error'];
      if (err is Map<String, dynamic>) {
        return ApiException(
          code: (err['code'] as String?) ?? 'ERROR_API',
          message: (err['message'] as String?) ?? 'Ocurrió un error en el servidor.',
          statusCode: status,
          details: err['details'],
        );
      }
      if (data['message'] is String) {
        return ApiException(
          code: 'HTTP_${status ?? 0}',
          message: data['message'] as String,
          statusCode: status,
          details: data['errors'],
        );
      }
    }

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ApiException(
          code: 'TIMEOUT',
          message: 'La conexión tardó demasiado. Intente de nuevo.',
        );
      case DioExceptionType.connectionError:
        return const ApiException(
          code: 'SIN_CONEXION',
          message: 'No se pudo conectar con el servidor de FisioAgenda.',
        );
      case DioExceptionType.badResponse:
        return ApiException(
          code: 'HTTP_${status ?? 0}',
          message: status != null && status >= 500
              ? 'El servidor tuvo un problema ($status). Intente de nuevo en un momento.'
              : 'El servidor respondió con un error ($status).',
          statusCode: status,
        );
      default:
        // Falla dentro de la app (interceptor, parseo, almacenamiento): sin respuesta HTTP.
        return ApiException(
          code: 'ERROR_CLIENTE',
          message: e.message ??
              (e.error != null
                  ? 'No se pudo preparar la solicitud: ${e.error}'
                  : 'Error inesperado de comunicación.'),
          statusCode: status,
        );
    }
  }

  bool get esConflicto => statusCode == 409;
  bool get esPagoRechazado => statusCode == 402;
  bool get esNoAutenticado => statusCode == 401;

  /// Extrae un resumen legible de errores de validación por campo si existen.
  String get mensajeDetallado {
    if (details is Map) {
      final entries = (details as Map).entries;
      final mensajes = <String>[];
      for (final entry in entries) {
        final v = entry.value;
        if (v is List && v.isNotEmpty) {
          mensajes.add(v.first.toString());
        } else if (v is String && entry.key == 'codigoRespuesta') {
          mensajes.add('Código: $v');
        }
      }
      if (mensajes.isNotEmpty) {
        return '$message (${mensajes.join(' • ')})';
      }
    }
    return message;
  }

  @override
  String toString() => 'ApiException($code, $statusCode): $message';
}
