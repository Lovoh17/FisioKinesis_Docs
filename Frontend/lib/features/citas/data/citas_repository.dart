import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/dio_client.dart';
import '../domain/cita.dart';

final citasRepositoryProvider = Provider<CitasRepository>((ref) {
  return CitasRepository(ref.watch(dioProvider));
});

final citaDetalleProvider = FutureProvider.family<Cita, int>((ref, id) {
  return ref.watch(citasRepositoryProvider).obtener(id);
});

class CitasRepository {
  CitasRepository(this._dio);

  final Dio _dio;

  Future<List<Cita>> listar({
    required String desde,
    required String hasta,
    int? fisioterapeutaId,
    int? consultorioId,
    String? estado,
    int? pacienteId,
  }) {
    return guardApi(() async {
      final res = await _dio.get<Map<String, dynamic>>(
        '/citas',
        queryParameters: {
          'desde': desde,
          'hasta': hasta,
          'fisioterapeutaId': ?fisioterapeutaId,
          'consultorioId': ?consultorioId,
          'estado': ?estado,
          'pacienteId': ?pacienteId,
        },
      );
      final list = res.data!['data'] as List<dynamic>;
      return list
          .map((e) => Cita.fromJson(e as Map<String, dynamic>))
          .toList();
    });
  }

  Future<Cita> obtener(int id) {
    return guardApi(() async {
      final res = await _dio.get<Map<String, dynamic>>('/citas/$id');
      return Cita.fromJson(res.data!);
    });
  }

  Future<List<HorarioLibreSlot>> disponibilidad({
    required int servicioId,
    required String modalidad,
    int? fisioterapeutaId,
    String? desde,
    int dias = 7,
  }) {
    return guardApi(() async {
      final res = await _dio.get<Map<String, dynamic>>(
        '/disponibilidad',
        queryParameters: {
          'servicioId': servicioId,
          'modalidad': modalidad,
          'fisioterapeutaId': ?fisioterapeutaId,
          'desde': ?desde,
          'dias': dias,
        },
      );
      final list = res.data!['data'] as List<dynamic>;
      return list
          .map((e) => HorarioLibreSlot.fromJson(e as Map<String, dynamic>))
          .toList();
    });
  }

  Future<Cita> crear({
    required int pacienteId,
    required int servicioId,
    required String modalidad,
    required String inicio,
    int? fisioterapeutaId,
    bool fisioElegido = false,
    int? consultorioId,
    int? direccionId,
    int? planId,
    String? notas,
  }) {
    return guardApi(() async {
      final res = await _dio.post<Map<String, dynamic>>(
        '/citas',
        data: {
          'pacienteId': pacienteId,
          'servicioId': servicioId,
          'modalidad': modalidad,
          'inicio': inicio,
          'fisioterapeutaId': ?fisioterapeutaId,
          'fisioElegido': fisioElegido,
          'consultorioId': ?consultorioId,
          'direccionId': ?direccionId,
          'planId': ?planId,
          if (notas != null && notas.isNotEmpty) 'notas': notas,
        },
      );
      return Cita.fromJson(res.data!);
    });
  }

  Future<Cita> confirmar(int id, {int? version}) {
    return guardApi(() async {
      final res = await _dio.post<Map<String, dynamic>>(
        '/citas/$id/confirmar',
        data: {'version': ?version},
      );
      return Cita.fromJson(res.data!);
    });
  }

  Future<Cita> checkIn(int id) {
    return guardApi(() async {
      final res = await _dio.post<Map<String, dynamic>>('/citas/$id/check-in');
      return Cita.fromJson(res.data!);
    });
  }

  Future<Cita> noShow(int id) {
    return guardApi(() async {
      final res = await _dio.post<Map<String, dynamic>>('/citas/$id/no-show');
      return Cita.fromJson(res.data!);
    });
  }

  Future<Cita> cancelar(
    int id, {
    required int motivoId,
    String canceladoPor = 'CLINICA',
    String? detalle,
  }) {
    return guardApi(() async {
      final res = await _dio.post<Map<String, dynamic>>(
        '/citas/$id/cancelar',
        data: {
          'motivoId': motivoId,
          'canceladoPor': canceladoPor,
          if (detalle != null && detalle.isNotEmpty) 'detalle': detalle,
        },
      );
      return Cita.fromJson(res.data!);
    });
  }

  Future<Cita> reprogramar(
    int id, {
    required String inicio,
    int? fisioterapeutaId,
    int? consultorioId,
  }) {
    return guardApi(() async {
      final res = await _dio.post<Map<String, dynamic>>(
        '/citas/$id/reprogramar',
        data: {
          'inicio': inicio,
          'fisioterapeutaId': ?fisioterapeutaId,
          'consultorioId': ?consultorioId,
        },
      );
      return Cita.fromJson(res.data!);
    });
  }
}
