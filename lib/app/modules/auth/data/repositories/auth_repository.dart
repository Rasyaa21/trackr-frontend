import 'package:dio/dio.dart';
import 'package:trackr_app/app/modules/auth/data/models/auth_response.dart';
import 'package:trackr_app/shared/api/api_service.dart';

class AuthRepository {
  final ApiService api;
  AuthRepository(this.api);

  Future<AuthResponse> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final res = await api.dio.post(
        "/auth/register",
        data: {'name': name, 'email': email, 'password': password},
      );
      final data = res.data['data'];
      return AuthResponse.fromJson(data);
    } on DioException catch (e) {
      final msg =
          e.response?.data?['message']?.toString() ?? 'Registrasi Gagal';
      throw Exception(msg);
    }
  }

  Future<AuthResponse> login({
    required String email,
    required String password,
  }) async {
    try {
      final res = await api.dio.post(
        "/auth/login",
        data: {'email': email, 'password': password},
      );
      final data = res.data['data'];
      return AuthResponse.fromJson(data);
    } on DioException catch (e) {
      final msg =
          e.response?.data?['message']?.toString() ??
          'Login Gagal, Silahkan Coba Lagi';
      throw Exception(msg);
    }
  }
}
