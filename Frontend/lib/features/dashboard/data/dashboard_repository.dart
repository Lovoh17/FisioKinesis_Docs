import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/dio_client.dart';
import '../../../core/utils/fecha_utils.dart';
import '../domain/dashboard_resumen.dart';

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepository(ref.watch(dioProvider));
});

final dashboardResumenProvider =
    FutureProvider.family<DashboardResumen, String>((ref, fecha) {
  return ref.watch(dashboardRepositoryProvider).resumen(fecha: fecha);
});

class DashboardRepository {
  DashboardRepository(this._dio);

  final Dio _dio;

  Future<DashboardResumen> resumen({String? fecha, int? fisioterapeutaId}) {
    return guardApi(() async {
      final res = await _dio.get<Map<String, dynamic>>(
        '/dashboard/resumen',
        queryParameters: {
          'fecha': fecha ?? FechaUtils.hoyGuatemalaYmd(),
          'fisioterapeutaId': ?fisioterapeutaId,
        },
      );
      return DashboardResumen.fromJson(res.data!);
    });
  }
}
