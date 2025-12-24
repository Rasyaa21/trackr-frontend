import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trackr_app/app/core/utils/validators/auth_validators.dart';
import 'package:trackr_app/app/modules/forgot_password/data/repositories/password_reset_repository.dart';
import 'package:trackr_app/app/routes/app_pages.dart';
import 'package:trackr_app/shared/api/api_service.dart';
import 'package:trackr_app/shared/storage/token_storage.dart';

class ForgotPasswordController extends GetxController {
  final ApiService api = Get.find<ApiService>();
  final TokenStorage tokenStorage = Get.find<TokenStorage>();
  late final PasswordResetRepository passwordResetRepository =
      PasswordResetRepository(api);
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();

  final isLoading = false.obs;

  final sendSuccess = false.obs;
  final errorMessage = ''.obs;

  void resetStates() {
    sendSuccess.value = false;
    errorMessage.value = '';
  }

  void clearFields() {
    emailController.clear();
  }

  String? validateEmail(String? value) => Validators.email(value);

  Future<void> sendResetEmail() async {
    if (formKey.currentState!.validate()) {
      isLoading.value = true;
      resetStates();
      try {
        final res = await passwordResetRepository.requestResetPassword(
          email: emailController.text.trim(),
        );
        sendSuccess.value = true;
      } catch (e) {
        errorMessage.value = e.toString().replaceFirst('Exception: ', '');
      } finally {
        isLoading.value = false;
      }
    }
  }

  void handleSendSuccess() {
    final email = emailController.text.trim();
    Get.offAllNamed(
      Routes.OTP_VERIFICATION,
      arguments: {'email': email, 'isPasswordReset': true},
    );
    clearFields();
    resetStates();
  }

  // Handle errors
  void handleError() {
    resetStates();
  }

  // Navigate back to auth
  void navigateToAuth() {
    Get.back();
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
