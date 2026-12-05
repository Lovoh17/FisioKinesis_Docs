import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/dio_client.dart';
import '../domain/orden.dart';

final pagosRepositoryProvider = Provider<PagosRepository>((ref) {
  return PagosRepository(ref.watch(dioProvider));
});

/// Filtro de Caja: solo con saldo + texto de búsqueda (paciente, expediente u orden).
typedef FiltroOrdenes = ({bool conSaldo, String q});

final ordenesProvider =
    FutureProvider.autoDispose.family<List<Orden>, FiltroOrdenes>((ref, f) {
  return ref.watch(pagosRepositoryProvider).listar(conSaldo: f.conSaldo, q: f.q);
});

class PagosRepository {
  PagosRepository(this._dio);

  final Dio _dio;

  Future<List<Orden>> listar({
    int? pacienteId,
    String? estado,
    bool conSaldo = false,
    String q = '',
  }) {
    return guardApi(() async {
      final res = await _dio.get<Map<String, dynamic>>(
        '/ordenes',
        queryParameters: {
          'pacienteId': ?pacienteId,
          'estado': ?estado,
          if (conSaldo) 'conSaldo': true,
          if (q.trim().isNotEmpty) 'q': q.trim(),
        },
      );
      final list = res.data!['data'] as List<dynamic>;
      return list
          .map((e) => Orden.fromJson(e as Map<String, dynamic>))
          .toList();
    });
  }

  Future<Orden> obtener(int id) {
    return guardApi(() async {
      final res = await _dio.get<Map<String, dynamic>>('/ordenes/$id');
      return Orden.fromJson(res.data!);
    });
  }

  Future<Orden> registrarPago({
    required int ordenId,
    required String metodo,
    required double monto,
    String? referencia,
  }) {
    return guardApi(() async {
      final res = await _dio.post<Map<String, dynamic>>(
        '/ordenes/$ordenId/pagos',
        data: {
          'metodo': metodo,
          'monto': monto,
          if (referencia != null && referencia.isNotEmpty) 'referencia': referencia,
        },
      );
      return Orden.fromJson(res.data!);
    });
  }
}
