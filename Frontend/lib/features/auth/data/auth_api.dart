import 'package:dio/dio.dart';

import '../../../core/network/dio_client.dart';

class AuthApi {
  AuthApi(this._dio);

  final Dio _dio;

  Future<Map<String, dynamic>> login(String email, String password) {
    return guardApi(() async {
      final res = await _dio.post<Map<String, dynamic>>(
        '/auth/login',
        data: {'email': email, 'password': password},
      );
      return res.data!;
    });
  }

  Future<Map<String, dynamic>> registro(Map<String, dynamic> payload) {
    return guardApi(() async {
      final res = await _dio.post<Map<String, dynamic>>(
        '/auth/registro',
        data: payload,
      );
      return res.data!;
    });
  }

  Future<Map<String, dynamic>> me() {
    return guardApi(() async {
      final res = await _dio.get<Map<String, dynamic>>('/me');
      return res.data!;
    });
  }

  Future<void> logout() {
    return guardApi(() => _dio.post<void>('/auth/logout'));
  }
}
