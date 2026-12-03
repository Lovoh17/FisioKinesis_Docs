import 'package:dio/dio.dart';
import 'package:fisioagenda/core/network/api_exception.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ApiException.fromDio', () {
    test('mapea contrato {error:{code,message,details}} del backend', () {
      final req = RequestOptions(path: '/portal/ordenes/1/pagar');
      final dioErr = DioException(
        requestOptions: req,
        type: DioExceptionType.badResponse,
        response: Response(
          requestOptions: req,
          statusCode: 402,
          data: {
            'error': {
              'code': 'PAGO_RECHAZADO',
              'message': 'Fondos insuficientes.',
              'details': {'codigoRespuesta': '51', 'intentosRestantes': 2},
            },
          },
        ),
      );

      final parsed = ApiException.fromDio(dioErr);
      expect(parsed.code, 'PAGO_RECHAZADO');
      expect(parsed.esPagoRechazado, isTrue);
      expect(parsed.mensajeDetallado, contains('Fondos insuficientes.'));
      expect(parsed.mensajeDetallado, contains('Código: 51'));
    });

    test('mapea error de conexión sin respuesta', () {
      final req = RequestOptions(path: '/ping');
      final dioErr = DioException(
        requestOptions: req,
        type: DioExceptionType.connectionError,
      );
      final parsed = ApiException.fromDio(dioErr);
      expect(parsed.code, 'SIN_CONEXION');
    });
  });
}
