import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/dio_client.dart';
import '../domain/fisioterapeuta.dart';

final personalRepositoryProvider = Provider<PersonalRepository>((ref) {
  return PersonalRepository(ref.watch(dioProvider));
});

final fisioterapeutasProvider = FutureProvider<List<FisioterapeutaItem>>((ref) {
  return ref.watch(personalRepositoryProvider).listarFisioterapeutas();
});

final ausenciasProvider = FutureProvider<List<AusenciaItem>>((ref) {
  return ref.watch(personalRepositoryProvider).listarAusencias();
});

class PersonalRepository {
  PersonalRepository(this._dio);

  final Dio _dio;

  Future<List<FisioterapeutaItem>> listarFisioterapeutas({
    int? servicioId,
    bool? domicilio,
  }) {
    return guardApi(() async {
      final res = await _dio.get<Map<String, dynamic>>(
        '/fisioterapeutas',
        queryParameters: {
          'servicioId': ?servicioId,
          if (domicilio == true) 'domicilio': true,
        },
      );
      final list = res.data!['data'] as List<dynamic>;
      return list
          .map((e) => FisioterapeutaItem.fromJson(e as Map<String, dynamic>))
          .toList();
    });
  }

  Future<List<BloqueHorarioItem>> obtenerHorarios(int fisioId, {String? fecha}) {
    return guardApi(() async {
      final res = await _dio.get<Map<String, dynamic>>(
        '/fisioterapeutas/$fisioId/horarios',
        queryParameters: {'fecha': ?fecha},
      );
      final list = res.data!['bloques'] as List<dynamic>;
      return list
          .map((e) => BloqueHorarioItem.fromJson(e as Map<String, dynamic>))
          .toList();
    });
  }

  Future<void> actualizarHorarios({
    required int fisioId,
    required String vigenteDesde,
    required List<BloqueHorarioItem> bloques,
  }) {
    return guardApi(() async {
      await _dio.put<Map<String, dynamic>>(
        '/fisioterapeutas/$fisioId/horarios',
        data: {
          'vigenteDesde': vigenteDesde,
          'bloques': bloques.map((b) => b.toJson()).toList(),
        },
      );
    });
  }

  Future<void> actualizarTarifaEleccion({
    required int fisioId,
    required double monto,
    required String vigenteDesde,
    bool confirmar = false,
  }) {
    return guardApi(() async {
      await _dio.post<Map<String, dynamic>>(
        '/fisioterapeutas/$fisioId/tarifas-eleccion',
        data: {'monto': monto, 'vigenteDesde': vigenteDesde, 'confirmar': confirmar},
      );
    });
  }

  Future<List<AusenciaItem>> listarAusencias({int? fisioId, String? estado}) {
    return guardApi(() async {
      final res = await _dio.get<Map<String, dynamic>>(
        '/ausencias',
        queryParameters: {
          'fisioterapeutaId': ?fisioId,
          'estado': ?estado,
        },
      );
      final list = res.data!['data'] as List<dynamic>;
      return list
          .map((e) => AusenciaItem.fromJson(e as Map<String, dynamic>))
          .toList();
    });
  }

  Future<AusenciaItem> crearAusencia({
    int? fisioterapeutaId,
    required int tipoAusenciaId,
    required String inicio,
    required String fin,
    String? motivo,
  }) {
    return guardApi(() async {
      final res = await _dio.post<Map<String, dynamic>>(
        '/ausencias',
        data: {
          'fisioterapeutaId': ?fisioterapeutaId,
          'tipoAusenciaId': tipoAusenciaId,
          'inicio': inicio,
          'fin': fin,
          if (motivo != null && motivo.isNotEmpty) 'motivo': motivo,
        },
      );
      return AusenciaItem.fromJson(res.data!);
    });
  }

  Future<AusenciaItem> resolverAusencia(int id, {required bool aprobar}) {
    return guardApi(() async {
      final accion = aprobar ? 'aprobar' : 'rechazar';
      final res = await _dio.post<Map<String, dynamic>>('/ausencias/$id/$accion');
      return AusenciaItem.fromJson(res.data!);
    });
  }
}
