import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/dio_client.dart';
import '../domain/paciente.dart';

final pacientesRepositoryProvider = Provider<PacientesRepository>((ref) {
  return PacientesRepository(ref.watch(dioProvider));
});

final pacientesListaProvider =
    FutureProvider.family<List<Paciente>, String>((ref, query) {
  return ref.watch(pacientesRepositoryProvider).buscar(query: query);
});

final pacienteDetalleProvider =
    FutureProvider.family<Paciente, int>((ref, id) {
  return ref.watch(pacientesRepositoryProvider).obtener(id);
});

class PacientesRepository {
  PacientesRepository(this._dio);

  final Dio _dio;

  Future<List<Paciente>> buscar({String query = ''}) {
    return guardApi(() async {
      final res = await _dio.get<Map<String, dynamic>>(
        '/pacientes',
        queryParameters: {if (query.trim().isNotEmpty) 'q': query.trim()},
      );
      final list = res.data!['data'] as List<dynamic>;
      return list
          .map((e) => Paciente.fromJson(e as Map<String, dynamic>))
          .toList();
    });
  }

  Future<Paciente> obtener(int id) {
    return guardApi(() async {
      final res = await _dio.get<Map<String, dynamic>>('/pacientes/$id');
      return Paciente.fromJson(res.data!);
    });
  }

  Future<Paciente> crear({
    required String nombres,
    required String apellidos,
    required String telefono,
    String? email,
    String? tipoDocumento,
    String? numeroDocumento,
    String? fechaNacimiento,
    String? sexo,
    String? medicoReferente,
    String? diagnosticoReferencia,
  }) {
    return guardApi(() async {
      final res = await _dio.post<Map<String, dynamic>>(
        '/pacientes',
        data: {
          'nombres': nombres,
          'apellidos': apellidos,
          'telefono': telefono,
          if (email != null && email.isNotEmpty) 'email': email,
          if (tipoDocumento != null && numeroDocumento != null && numeroDocumento.isNotEmpty) ...{
            'tipoDocumento': tipoDocumento,
            'numeroDocumento': numeroDocumento,
          },
          if (fechaNacimiento != null && fechaNacimiento.isNotEmpty)
            'fechaNacimiento': fechaNacimiento,
          if (sexo != null && sexo.isNotEmpty) 'sexo': sexo,
          if (medicoReferente != null && medicoReferente.isNotEmpty)
            'medicoReferente': medicoReferente,
          if (diagnosticoReferencia != null && diagnosticoReferencia.isNotEmpty)
            'diagnosticoReferencia': diagnosticoReferencia,
        },
      );
      return Paciente.fromJson(res.data!);
    });
  }

  Future<Paciente> agregarCondicion({
    required int pacienteId,
    required String tipo,
    required String descripcion,
    String? fecha,
  }) {
    return guardApi(() async {
      final res = await _dio.post<Map<String, dynamic>>(
        '/pacientes/$pacienteId/condiciones',
        data: {
          'tipo': tipo,
          'descripcion': descripcion,
          if (fecha != null && fecha.isNotEmpty) 'fecha': fecha,
        },
      );
      return Paciente.fromJson(res.data!);
    });
  }
}
