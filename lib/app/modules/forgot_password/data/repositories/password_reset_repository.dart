import 'package:dio/dio.dart';
import 'package:trackr_app/app/modules/forgot_password/data/models/otp_password_change_dto.dart';
import 'package:trackr_app/shared/api/api_service.dart';

class PasswordResetRepository {
  final ApiService api;
  PasswordResetRepository(this.api);

  Future<OtpPasswordChangeDto> requestResetPassword({
    required String email,
  }) async {
    try {
      final res = await api.dio.post(
        "/auth/request-change-password",
        data: {'email': email},
      );
      final data = res.data['data'];
      return OtpPasswordChangeDto.fromJson(data);
    } on DioException catch (e) {
      final msg =
          e.response?.data?['message']?.toString() ??
          'Login Gagal, Silahkan Coba Lagi';
      throw Exception(msg);
    }
  }
}
