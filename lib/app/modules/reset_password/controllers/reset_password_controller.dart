import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trackr_app/app/core/utils/validators/auth_validators.dart';
import 'package:trackr_app/app/routes/app_pages.dart';
import 'package:trackr_app/shared/api/api_service.dart';
import '../repositories/reset_password_repository.dart';

class ResetPasswordController extends GetxController {
  final ApiService api = Get.find<ApiService>();

  late final ResetPasswordRepository resetPasswordRepository =
      ResetPasswordRepository(api);
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  final isLoading = false.obs;
  final obscureNewPassword = true.obs;
  final obscureConfirmPassword = true.obs;

  final resetSuccess = false.obs;
  final errorMessage = ''.obs;

  String get verifyToken => Get.arguments?['verification_token'] ?? '';
  String get email => Get.arguments?['email'] ?? 'user@example.com';

  void resetStates() {
    resetSuccess.value = false;
    errorMessage.value = '';
  }

  void clearFields() {
    newPasswordController.clear();
    confirmPasswordController.clear();
  }

  String? validateNewPassword(String? value) =>
      Validators.passwordRegistration(value);
  String? validateConfirmPassword(String? value) =>
      Validators.confirmPassword(value, newPasswordController.text);

  void toggleNewPasswordVisibility() {
    obscureNewPassword.value = !obscureNewPassword.value;
  }

  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }

  // Passwords validation
  bool validatePasswords() {
    if (newPasswordController.text.isEmpty) {
      errorMessage.value = 'Please enter new password';
      return false;
    }

    if (newPasswordController.text.length < 6) {
      errorMessage.value = 'Password must be at least 6 characters';
      return false;
    }

    if (confirmPasswordController.text.isEmpty) {
      errorMessage.value = 'Please confirm your password';
      return false;
    }

    if (newPasswordController.text != confirmPasswordController.text) {
      errorMessage.value = 'Passwords do not match';
      return false;
    }

    return true;
  }

  Future<void> resetPassword() async {
    if (formKey.currentState!.validate()) {
      try {
        isLoading.value = true;
        resetStates();

        await resetPasswordRepository.resetPassword(
          password: newPasswordController.text,
          confirmPassword: confirmPasswordController.text,
          verifyToken: verifyToken,
        );

        resetSuccess.value = true;
      } catch (e) {
        errorMessage.value = e.toString().replaceAll('Exception: ', '');
      } finally {
        isLoading.value = false;
      }
    }
  }

  void handleResetSuccess() {
    resetStates();
    clearFields();
    Get.offAllNamed(Routes.AUTH);
  }

  void handleError() {
    resetStates();
  }

  @override
  void onInit() {
    super.onInit();
    String? email = Get.arguments?['email'];
    String? verificationToken = Get.arguments?['verification_token'];

    if (email == null || verificationToken == null) {
      Get.back();
      Get.snackbar(
        'Error',
        'Invalid access. Please try again.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  @override
  void onClose() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
