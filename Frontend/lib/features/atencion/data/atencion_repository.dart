import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/dio_client.dart';
import '../domain/atencion.dart';

final atencionRepositoryProvider = Provider<AtencionRepository>((ref) {
  return AtencionRepository(ref.watch(dioProvider));
});

final planDetalleProvider =
    FutureProvider.family<PlanTratamiento, int>((ref, planId) {
  return ref.watch(atencionRepositoryProvider).verPlan(planId);
});

class AtencionRepository {
  AtencionRepository(this._dio);

  final Dio _dio;

  Future<void> iniciarCita(int citaId) {
    return guardApi(() => _dio.post<void>('/citas/$citaId/iniciar'));
  }

  Future<Map<String, dynamic>> finalizarCita(
    int citaId, {
    int? evaInicial,
    int? evaFinal,
    String? observaciones,
    String? indicaciones,
    List<int> tecnicas = const [],
  }) {
    return guardApi(() async {
      final res = await _dio.post<Map<String, dynamic>>(
        '/citas/$citaId/finalizar',
        data: {
          'evaInicial': ?evaInicial,
          'evaFinal': ?evaFinal,
          'observaciones': ?observaciones,
          'indicaciones': ?indicaciones,
          'tecnicas': tecnicas,
        },
      );
      return res.data!;
    });
  }

  Future<NotaEvolucion?> verNota(int citaId) {
    return guardApi(() async {
      final res = await _dio.get<Map<String, dynamic>>('/citas/$citaId/nota');
      return NotaEvolucion.fromJson(res.data!);
    });
  }

  Future<NotaEvolucion> editarNota(
    int citaId, {
    int? evaInicial,
    int? evaFinal,
    String? observaciones,
    String? indicaciones,
    List<int> tecnicas = const [],
  }) {
    return guardApi(() async {
      final res = await _dio.put<Map<String, dynamic>>(
        '/citas/$citaId/nota',
        data: {
          'evaInicial': ?evaInicial,
          'evaFinal': ?evaFinal,
          'observaciones': ?observaciones,
          'indicaciones': ?indicaciones,
          'tecnicas': tecnicas,
        },
      );
      return NotaEvolucion.fromJson(res.data!);
    });
  }

  Future<NotaEvolucion> agregarAdendum(int citaId, String texto) {
    return guardApi(() async {
      final res = await _dio.post<Map<String, dynamic>>(
        '/citas/$citaId/nota/adendum',
        data: {'texto': texto},
      );
      return NotaEvolucion.fromJson(res.data!);
    });
  }

  Future<PlanTratamiento> crearPlan({
    required int pacienteId,
    required String diagnostico,
    String? objetivo,
    required int sesionesPrescritas,
  }) {
    return guardApi(() async {
      final res = await _dio.post<Map<String, dynamic>>(
        '/pacientes/$pacienteId/planes',
        data: {
          'diagnostico': diagnostico,
          if (objetivo != null && objetivo.isNotEmpty) 'objetivo': objetivo,
          'sesionesPrescritas': sesionesPrescritas,
        },
      );
      return PlanTratamiento.fromJson(res.data!);
    });
  }

  Future<PlanTratamiento> verPlan(int planId) {
    return guardApi(() async {
      final res = await _dio.get<Map<String, dynamic>>('/planes/$planId');
      return PlanTratamiento.fromJson(res.data!);
    });
  }

  Future<PlanTratamiento> cerrarPlan(
    int planId, {
    required String estado,
    String? motivo,
  }) {
    return guardApi(() async {
      final res = await _dio.post<Map<String, dynamic>>(
        '/planes/$planId/cerrar',
        data: {
          'estado': estado,
          if (motivo != null && motivo.isNotEmpty) 'motivo': motivo,
        },
      );
      return PlanTratamiento.fromJson(res.data!);
    });
  }
}
