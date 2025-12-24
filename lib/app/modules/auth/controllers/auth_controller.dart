import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trackr_app/app/core/utils/validators/auth_validators.dart';
import 'package:trackr_app/app/modules/auth/data/repositories/auth_repository.dart';
import 'package:trackr_app/app/routes/app_pages.dart';
import 'package:trackr_app/shared/api/api_service.dart';
import 'package:trackr_app/shared/storage/token_storage.dart';

class AuthController extends GetxController {
  final ApiService api = Get.find<ApiService>();
  final TokenStorage tokenStorage = Get.find<TokenStorage>();
  late final AuthRepository authRepository = AuthRepository(api);
  final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> registerFormKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final TextEditingController registerUsernameController =
      TextEditingController();
  final TextEditingController registerEmailController = TextEditingController();
  final TextEditingController registerPasswordController =
      TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  final isLogin = true.obs;
  final isLoading = false.obs;

  final loginSuccess = false.obs;
  final registerSuccess = false.obs;
  final errorMessage = ''.obs;

  void toggleAuthMode() {
    isLogin.value = !isLogin.value;
    loginFormKey.currentState?.reset();
    registerFormKey.currentState?.reset();
    clearFields();
    resetStates();
  }

  void clearFields() {
    emailController.clear();
    passwordController.clear();
    registerUsernameController.clear();
    registerEmailController.clear();
    registerPasswordController.clear();
    confirmPasswordController.clear();
  }

  void resetStates() {
    loginSuccess.value = false;
    registerSuccess.value = false;
    errorMessage.value = '';
  }

  String? validateLoginEmail(String? value) => Validators.email(value);
  String? validateLoginPassword(String? value) =>
      Validators.passwordLogin(value);
  String? validateRegisterUsername(String? value) => Validators.username(value);
  String? validateRegisterEmail(String? value) => Validators.email(value);
  String? validateRegisterPassword(String? value) =>
      Validators.passwordRegistration(value);
  String? validateConfirmPassword(String? value) =>
      Validators.confirmPassword(value, registerPasswordController.text);

  Future<void> login() async {
    final form = loginFormKey.currentState;
    if (form == null || !form.validate()) return;
    if (isLoading.value) return;

    isLoading.value = true;
    resetStates();

    try {
      final res = await authRepository.login(
        email: emailController.text.trim(),
        password: passwordController.text,
      );
      await tokenStorage.saveToken(res.token);

      loginSuccess.value = true;

      if (!res.user.isEmailVerified) {
        handleRegisterSuccess();
        return;
      }

      handleLoginSuccess();
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> register() async {
    final form = registerFormKey.currentState;
    if (form == null || !form.validate()) return;

    if (isLoading.value) return;
    isLoading.value = true;
    resetStates();

    try {
      final res = await authRepository.register(
        name: registerUsernameController.text.trim(),
        email: registerEmailController.text.trim(),
        password: registerPasswordController.text,
      );

      await tokenStorage.saveToken(res.token);

      registerSuccess.value = true;
      handleRegisterSuccess();
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }

  void handleLoginSuccess() {
    resetStates();
    clearFields();
    Get.offAllNamed(Routes.DASHBOARD);
  }

  void handleRegisterSuccess() {
    final email = registerEmailController.text.trim().isNotEmpty
        ? registerEmailController.text.trim()
        : emailController.text.trim();
    resetStates();
    clearFields();
    isLogin.value = true;
    Get.offAllNamed(Routes.OTP_VERIFICATION, arguments: {'email': email});
  }

  void navigateToForgotPassword() {
    resetStates();
    Get.offAllNamed(Routes.FORGOT_PASSWORD);
  }

  void handleError() {
    resetStates();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    registerUsernameController.dispose();
    registerEmailController.dispose();
    registerPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
