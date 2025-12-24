import 'package:dio/dio.dart';
import 'package:trackr_app/shared/api/api_service.dart';

class ResetPasswordRepository {
  final ApiService api;
  ResetPasswordRepository(this.api);

  Future<void> resetPassword({
    required String password,
    required String confirmPassword,
    required String verifyToken,
  }) async {
    try {
      final res = await api.dio.post(
        "/auth/change-password?token=$verifyToken",
        data: {'new_password': password, 'confirm_password': confirmPassword},
      );
      final data = res.data['data'];
      return;
    } on DioException catch (e) {
      final msg =
          e.response?.data?['message']?.toString() ??
          'Reset Password Gagal, Silahkan Coba Lagi';
      throw Exception(msg);
    }
  }
}
