import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:trackr_app/app/modules/otp_verification/repositories/otp_verification_repository.dart';
import 'dart:async';
import 'package:trackr_app/app/routes/app_pages.dart';
import 'package:trackr_app/shared/api/api_service.dart';
import 'package:trackr_app/shared/storage/token_storage.dart';
import '../../reset_password/views/reset_password_view.dart';

class OtpVerificationController extends GetxController {
  final ApiService api = Get.find<ApiService>();
  final TokenStorage tokenStorage = Get.find<TokenStorage>();
  late final OtpVerificationRepository otpRepository =
      OtpVerificationRepository(api);
  final List<TextEditingController> otpControllers = List.generate(
    6,
    (index) => TextEditingController(),
  );
  final List<FocusNode> focusNodes = List.generate(6, (index) => FocusNode());

  final isLoading = false.obs;
  final resendLoading = false.obs;
  final remainingTime = 60.obs;
  final canResend = false.obs;

  final verificationSuccess = false.obs;
  final resendSuccess = false.obs;
  final errorMessage = ''.obs;

  Timer? _timer;

  String get email => Get.arguments?['email'] ?? 'user@example.com';
  bool get isPasswordReset => Get.arguments?['isPasswordReset'] ?? false;

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  void startTimer() {
    remainingTime.value = 60;
    canResend.value = false;

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (remainingTime.value > 0) {
        remainingTime.value--;
      } else {
        canResend.value = true;
        timer.cancel();
      }
    });
  }

  void resetStates() {
    verificationSuccess.value = false;
    resendSuccess.value = false;
    errorMessage.value = '';
  }

  void onOtpChanged(int index, String value) {
    if (value.isNotEmpty) {
      if (index < 5) {
        focusNodes[index + 1].requestFocus();
      } else {
        focusNodes[index].unfocus();
      }
    }
  }

  void onBackspace(int index) {
    if (index > 0) {
      otpControllers[index].clear();
      focusNodes[index - 1].requestFocus();
    } else {
      otpControllers[index].clear();
    }
  }

  String getOtpCode() {
    return otpControllers.map((controller) => controller.text).join();
  }

  bool isOtpComplete() {
    return getOtpCode().length == 6;
  }

  void clearOtp() {
    for (var controller in otpControllers) {
      controller.clear();
    }
    if (focusNodes.isNotEmpty) {
      focusNodes[0].requestFocus();
    }
  }

  Future<void> verifyOtp() async {
    final otp = getOtpCode();

    if (otp.length != 6) {
      errorMessage.value = 'Kode OTP harus 6 digit';
      return;
    }

    if (isPasswordReset) {
      try {
        final res = await otpRepository.verifyOtpPasswordChange(
          otp: otp,
          email: email,
        );
        handleVerificationSuccess(verificationToken: res.verifyToken);
        return;
      } catch (e) {
        errorMessage.value = e.toString().replaceFirst('Exception: ', '');
      } finally {
        isLoading.value = false;
      }
    }

    if (isLoading.value) return;
    isLoading.value = true;
    resetStates();

    try {
      final res = await otpRepository.verifyEmail(otp: otp);

      await tokenStorage.saveToken(res.accessToken);

      verificationSuccess.value = true;
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> resendOtp() async {
    if (!canResend.value) return;

    resendLoading.value = true;
    resetStates();
    try {
      final res = await otpRepository.resendEmailVerification();
      resendSuccess.value = true;
      clearOtp();
      startTimer();
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    } finally {
      resendLoading.value = false;
    }
  }

  void handleVerificationSuccess({String? verificationToken}) {
    resetStates();
    clearOtp();

    if (isPasswordReset) {
      Get.offAllNamed(
        Routes.RESET_PASSWORD,
        arguments: {'email': email, 'verification_token': verificationToken},
      );
    } else {
      Get.offAllNamed(Routes.DASHBOARD);
    }
  }

  void handleResendSuccess() {
    resetStates();
  }

  void handleError() {
    resetStates();
  }

  @override
  void onClose() {
    _timer?.cancel();

    for (var controller in otpControllers) {
      controller.dispose();
    }
    for (var node in focusNodes) {
      node.dispose();
    }
    super.onClose();
  }
}
