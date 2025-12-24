import 'package:dio/dio.dart';
import 'package:trackr_app/app/modules/forgot_password/data/models/otp_password_change_dto.dart';
import 'package:trackr_app/app/modules/otp_verification/data/models/otp_verification_dto.dart';
import 'package:trackr_app/shared/api/api_service.dart';

class OtpVerificationRepository {
  final ApiService api;
  OtpVerificationRepository(this.api);

  Future<OtpVerificationDto> verifyEmail({required String otp}) async {
    try {
      final res = await api.dio.post(
        "/auth/verify-email",
        data: {'token_otp': otp},
      );
      final data = res.data['data'];
      return OtpVerificationDto.fromJson(data);
    } on DioException catch (e) {
      final msg =
          e.response?.data?['message']?.toString() ?? 'Registrasi Gagal';
      throw Exception(msg);
    }
  }

  Future<OtpPasswordChangeDto> verifyOtpPasswordChange({
    required String otp,
    required String email,
  }) async {
    try {
      final res = await api.dio.post(
        "/auth/verify-otp-password-change",
        data: {'token_otp': otp, 'email': email},
      );
      final data = res.data['data'];
      return OtpPasswordChangeDto.fromJson(data);
    } on DioException catch (e) {
      final msg =
          e.response?.data?['message']?.toString() ?? 'Registrasi Gagal';
      throw Exception(msg);
    }
  }

  Future<void> resendEmailVerification() async {
    try {
      final res = await api.dio.post("/auth/resend-verification");
      final data = res.data['data'];
      return;
    } on DioException catch (e) {
      final msg =
          e.response?.data?['message']?.toString() ?? 'Registrasi Gagal';
      throw Exception(msg);
    }
  }
}
