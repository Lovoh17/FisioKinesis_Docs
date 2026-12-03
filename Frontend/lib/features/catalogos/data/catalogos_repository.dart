import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/dio_client.dart';
import '../domain/catalogos.dart';

final catalogosRepositoryProvider = Provider<CatalogosRepository>((ref) {
  return CatalogosRepository(ref.watch(dioProvider));
});

final catalogosProvider = FutureProvider<CatalogosData>((ref) {
  return ref.watch(catalogosRepositoryProvider).obtenerCatalogos();
});

final feriadosProvider = FutureProvider<List<FeriadoItem>>((ref) {
  return ref.watch(catalogosRepositoryProvider).listarFeriados();
});

class CatalogosRepository {
  CatalogosRepository(this._dio);

  final Dio _dio;

  Future<CatalogosData> obtenerCatalogos() {
    return guardApi(() async {
      final res = await _dio.get<Map<String, dynamic>>('/catalogos');
      return CatalogosData.fromJson(res.data!);
    });
  }

  Future<void> registrarPrecio({
    required int servicioId,
    required String modalidad,
    required double precio,
    required String vigenteDesde,
  }) {
    return guardApi(() async {
      await _dio.post<void>(
        '/servicios/$servicioId/precios',
        data: {
          'modalidad': modalidad,
          'precio': precio,
          'vigenteDesde': vigenteDesde,
        },
      );
    });
  }

  Future<List<FeriadoItem>> listarFeriados() {
    return guardApi(() async {
      final res = await _dio.get<Map<String, dynamic>>('/feriados');
      final list = res.data!['data'] as List<dynamic>;
      return list
          .map((e) => FeriadoItem.fromJson(e as Map<String, dynamic>))
          .toList();
    });
  }

  Future<void> crearFeriado({
    required String fecha,
    required String nombre,
    bool cierraClinica = true,
  }) {
    return guardApi(() async {
      await _dio.post<void>(
        '/feriados',
        data: {
          'fecha': fecha,
          'nombre': nombre,
          'cierraClinica': cierraClinica,
        },
      );
    });
  }

  Future<void> eliminarFeriado(String fecha) {
    return guardApi(() => _dio.delete<void>('/feriados/$fecha'));
  }
}
