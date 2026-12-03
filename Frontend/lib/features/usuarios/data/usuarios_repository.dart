import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/dio_client.dart';
import '../../auth/domain/usuario.dart';

final usuariosRepositoryProvider = Provider<UsuariosRepository>((ref) {
  return UsuariosRepository(ref.watch(dioProvider));
});

final usuariosListaProvider = FutureProvider<List<Usuario>>((ref) {
  return ref.watch(usuariosRepositoryProvider).listar();
});

class UsuariosRepository {
  UsuariosRepository(this._dio);

  final Dio _dio;

  Future<List<Usuario>> listar({String? rol}) {
    return guardApi(() async {
      final res = await _dio.get<Map<String, dynamic>>(
        '/usuarios',
        queryParameters: {'rol': ?rol},
      );
      final list = res.data!['data'] as List<dynamic>;
      return list
          .map((e) => Usuario.fromJson(e as Map<String, dynamic>))
          .toList();
    });
  }

  Future<Usuario> crear({
    required String nombres,
    required String apellidos,
    required String email,
    required String password,
    String? telefono,
    required List<String> roles,
    Map<String, dynamic>? fisioterapeuta,
  }) {
    return guardApi(() async {
      final res = await _dio.post<Map<String, dynamic>>(
        '/usuarios',
        data: {
          'nombres': nombres,
          'apellidos': apellidos,
          'email': email,
          'password': password,
          if (telefono != null && telefono.isNotEmpty) 'telefono': telefono,
          'roles': roles,
          'fisioterapeuta': ?fisioterapeuta,
        },
      );
      return Usuario.fromJson(res.data!);
    });
  }

  Future<Usuario> actualizar(
    int id, {
    bool? activo,
    String? password,
    List<String>? roles,
  }) {
    return guardApi(() async {
      final res = await _dio.patch<Map<String, dynamic>>(
        '/usuarios/$id',
        data: {
          'activo': ?activo,
          if (password != null && password.isNotEmpty) 'password': password,
          'roles': ?roles,
        },
      );
      return Usuario.fromJson(res.data!);
    });
  }
}
