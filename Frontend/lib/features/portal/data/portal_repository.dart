import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/dio_client.dart';
import '../../catalogos/domain/catalogos.dart';
import '../../citas/domain/cita.dart';
import '../../pagos/domain/orden.dart';
import '../../personal/domain/fisioterapeuta.dart';
import '../domain/portal_models.dart';

final portalRepositoryProvider = Provider<PortalRepository>((ref) {
  return PortalRepository(ref.watch(dioProvider));
});

final portalServiciosProvider = FutureProvider<List<ServicioItem>>((ref) {
  return ref.watch(portalRepositoryProvider).servicios();
});

final portalMisCitasProvider = FutureProvider<MisCitasPortal>((ref) {
  return ref.watch(portalRepositoryProvider).misCitas();
});

final portalMisOrdenesProvider = FutureProvider<List<Orden>>((ref) {
  return ref.watch(portalRepositoryProvider).misOrdenes();
});

class PortalRepository {
  PortalRepository(this._dio);

  final Dio _dio;

  Future<List<ServicioItem>> servicios() {
    return guardApi(() async {
      final res = await _dio.get<Map<String, dynamic>>('/portal/servicios');
      final list = res.data!['data'] as List<dynamic>;
      return list
          .map((e) => ServicioItem.fromJson(e as Map<String, dynamic>))
          .toList();
    });
  }

  Future<List<FisioterapeutaItem>> fisioterapeutas({
    required int servicioId,
    String modalidad = 'CLINICA',
  }) {
    return guardApi(() async {
      final res = await _dio.get<Map<String, dynamic>>(
        '/portal/fisioterapeutas',
        queryParameters: {'servicioId': servicioId, 'modalidad': modalidad},
      );
      final list = res.data!['data'] as List<dynamic>;
      return list
          .map((e) => FisioterapeutaItem.fromJson(e as Map<String, dynamic>))
          .toList();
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
        '/portal/disponibilidad',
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

  Future<ReservaPortalResult> reservar({
    required int servicioId,
    required String modalidad,
    int? fisioterapeutaId,
    required String inicio,
    required String pago,
    int? direccionId,
  }) {
    return guardApi(() async {
      final res = await _dio.post<Map<String, dynamic>>(
        '/portal/reservas',
        data: {
          'servicioId': servicioId,
          'modalidad': modalidad,
          'fisioterapeutaId': ?fisioterapeutaId,
          'inicio': inicio,
          'pago': pago,
          'direccionId': ?direccionId,
        },
      );
      return ReservaPortalResult.fromJson(res.data!);
    });
  }

  Future<Map<String, dynamic>> pagarOrden({
    required int ordenId,
    required String numero,
    required int mesVence,
    required int anioVence,
    required String cvv,
    required String titular,
  }) {
    return guardApi(() async {
      final res = await _dio.post<Map<String, dynamic>>(
        '/portal/ordenes/$ordenId/pagar',
        data: {
          'numero': numero,
          'mesVence': mesVence,
          'anioVence': anioVence,
          'cvv': cvv,
          'titular': titular,
        },
      );
      return res.data!;
    });
  }

  Future<MisCitasPortal> misCitas() {
    return guardApi(() async {
      final res = await _dio.get<Map<String, dynamic>>('/portal/citas');
      return MisCitasPortal.fromJson(res.data!);
    });
  }

  Future<List<Orden>> misOrdenes() {
    return guardApi(() async {
      final res = await _dio.get<Map<String, dynamic>>('/portal/ordenes');
      final list = res.data!['data'] as List<dynamic>;
      return list
          .map((e) => Orden.fromJson(e as Map<String, dynamic>))
          .toList();
    });
  }

  Future<void> cancelarCita(int id, {int? motivoId, String? detalle}) {
    return guardApi(() async {
      await _dio.post<Map<String, dynamic>>(
        '/portal/citas/$id/cancelar',
        data: {
          'motivoId': ?motivoId,
          if (detalle != null && detalle.isNotEmpty) 'detalle': detalle,
        },
      );
    });
  }

  Future<Cita> reprogramarCita(int id, {required String inicio}) {
    return guardApi(() async {
      final res = await _dio.post<Map<String, dynamic>>(
        '/portal/citas/$id/reprogramar',
        data: {'inicio': inicio},
      );
      return Cita.fromJson(res.data!);
    });
  }
}
