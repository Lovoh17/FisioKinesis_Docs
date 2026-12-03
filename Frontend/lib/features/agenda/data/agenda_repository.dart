import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/dio_client.dart';
import '../domain/calendario_data.dart';

final agendaRepositoryProvider = Provider<AgendaRepository>((ref) {
  return AgendaRepository(ref.watch(dioProvider));
});

class AgendaQuery {
  const AgendaQuery({
    required this.desde,
    required this.hasta,
    this.fisioterapeutaId,
  });

  final String desde;
  final String hasta;
  final int? fisioterapeutaId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AgendaQuery &&
          desde == other.desde &&
          hasta == other.hasta &&
          fisioterapeutaId == other.fisioterapeutaId;

  @override
  int get hashCode => Object.hash(desde, hasta, fisioterapeutaId);
}

final calendarioProvider =
    FutureProvider.family<CalendarioData, AgendaQuery>((ref, query) {
  return ref.watch(agendaRepositoryProvider).calendario(
        desde: query.desde,
        hasta: query.hasta,
        fisioterapeutaId: query.fisioterapeutaId,
      );
});

class AgendaRepository {
  AgendaRepository(this._dio);

  final Dio _dio;

  Future<CalendarioData> calendario({
    required String desde,
    required String hasta,
    int? fisioterapeutaId,
  }) {
    return guardApi(() async {
      final res = await _dio.get<Map<String, dynamic>>(
        '/calendario',
        queryParameters: {
          'desde': desde,
          'hasta': hasta,
          'fisioterapeutaId': ?fisioterapeutaId,
        },
      );
      return CalendarioData.fromJson(res.data!);
    });
  }
}
