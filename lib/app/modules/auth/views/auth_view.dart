import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:panara_dialogs/panara_dialogs.dart';
import 'package:trackr_app/app/core/theme/app_colors.dart';
import 'package:trackr_app/app/core/theme/font.dart';
import 'package:trackr_app/app/core/values/app_spacing.dart';
import 'package:trackr_app/app/core/widget/panara_info_dialog.dart';
import 'package:trackr_app/app/core/widget/primary_button.dart';
import 'package:trackr_app/app/core/widget/textfield_label.dart';

import '../controllers/auth_controller.dart';

class AuthView extends GetView<AuthController> {
  const AuthView({super.key});

  @override
  Widget build(BuildContext context) {
    ever(controller.loginSuccess, (success) {
      if (success) {
        showInfoDialog(
          context,
          title: "Login Berhasil!",
          message: "Selamat datang kembali! Anda berhasil masuk ke akun Anda.",
          onOk: controller.handleLoginSuccess,
        );
      }
    });

    ever(controller.registerSuccess, (success) {
      if (success) {
        showInfoDialog(
          context,
          title: "Registrasi Berhasil!",
          message:
              "Akun Anda telah berhasil dibuat. Silahkan login untuk melanjutkan.",
          onOk: controller.handleRegisterSuccess,
        );
      }
    });

    ever(controller.errorMessage, (message) {
      if (message.isNotEmpty) {
        showErrorDialog(
          context,
          title: "Terjadi Kesalahan",
          message: message,
          onOk: controller.handleError,
        );
      }
    });
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.primaryGreen,
        title: Obx(
          () => Text(
            controller.isLogin.value ? "Login" : "Register",
            style: AppFonts.heading2.copyWith(color: Colors.white),
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(color: AppColors.primaryGreen),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.x3,
                  vertical: AppSpacing.x2,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(
                      () => Text(
                        controller.isLogin.value
                            ? "Selamat Datang!"
                            : "Daftar Akun Baru",
                        style: AppFonts.heading1.copyWith(color: Colors.white),
                      ),
                    ),
                    Obx(
                      () => Text(
                        controller.isLogin.value
                            ? "Silahkan login untuk melanjutkan"
                            : "Silahkan daftar untuk memulai",
                        style: AppFonts.bodyLarge.copyWith(color: Colors.white),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        softWrap: true,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Expanded(
            flex: 10,
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.x3),
                child: Obx(
                  () => AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    switchInCurve: Curves.easeOut,
                    switchOutCurve: Curves.easeIn,
                    transitionBuilder: (child, animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0.0, 0.02),
                            end: Offset.zero,
                          ).animate(animation),
                          child: child,
                        ),
                      );
                    },
                    child: controller.isLogin.value
                        ? _buildLoginForm(key: const ValueKey('login'))
                        : _buildRegisterForm(key: const ValueKey('register')),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginForm({Key? key}) {
    return Form(
      key: controller.loginFormKey,
      child: Column(
        key: key,
        children: [
          SizedBox(height: AppSpacing.x1),
          TextfieldLabel(
            controller: controller.emailController,
            label: "Email",
            hintText: "Johndoe@example.com",
            obscureText: false,
            showPasswordToggle: false,
            keyboardType: TextInputType.emailAddress,
            prefixIcon: Icon(Icons.email),
            validator: controller.validateLoginEmail,
          ),
          SizedBox(height: AppSpacing.x3),

          // Password Field
          TextfieldLabel(
            label: "Password",
            hintText: "Masukkan password",
            controller: controller.passwordController,
            obscureText: true,
            showPasswordToggle: true,
            prefixIcon: Icon(Icons.lock),
            validator: controller.validateLoginPassword,
          ),
          SizedBox(height: AppSpacing.x1),
          GestureDetector(
            onTap: () => controller.navigateToForgotPassword(),
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                "Lupa Password?",
                textAlign: TextAlign.end,
                style: AppFonts.bodyMedium.copyWith(
                  color: AppColors.primaryGreen,
                  fontWeight: AppFonts.medium,
                ),
              ),
            ),
          ),

          SizedBox(height: AppSpacing.x4),

          Obx(
            () => PrimaryButton(
              text: "Login",
              onPressed: () {
                controller.login();
              },
              isLoading: controller.isLoading.value,
            ),
          ),

          SizedBox(height: AppSpacing.x4),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Belum punya akun? ",
                style: AppFonts.bodyMedium.copyWith(color: Colors.grey[400]),
              ),
              GestureDetector(
                onTap: controller.toggleAuthMode,
                child: Text(
                  "Daftar di sini",
                  style: AppFonts.bodyMedium.copyWith(
                    color: AppColors.primaryGreen,
                    fontWeight: AppFonts.medium,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRegisterForm({Key? key}) {
    return Form(
      key: controller.registerFormKey,
      child: Column(
        key: key,
        children: [
          SizedBox(height: AppSpacing.x4),
          TextfieldLabel(
            controller: controller.registerUsernameController,
            label: "Username",
            hintText: "John Doe",
            obscureText: false,
            showPasswordToggle: false,
            keyboardType: TextInputType.text,
            prefixIcon: Icon(Icons.person),
            validator: controller.validateRegisterUsername,
          ),

          SizedBox(height: AppSpacing.x3),

          // Email Field
          TextfieldLabel(
            controller: controller.registerEmailController,
            label: "Email",
            hintText: "Johndoe@example.com",
            obscureText: false,
            showPasswordToggle: false,
            keyboardType: TextInputType.emailAddress,
            prefixIcon: Icon(Icons.email),
            validator: controller.validateRegisterEmail,
          ),

          SizedBox(height: AppSpacing.x3),

          // Password Field with Validation
          TextfieldLabel(
            label: "Password",
            hintText: "Masukkan password",
            controller: controller.registerPasswordController,
            obscureText: true,
            showPasswordToggle: true,
            enablePasswordValidation: true,
            prefixIcon: Icon(Icons.lock),
            validator: controller.validateRegisterPassword,
          ),

          SizedBox(height: AppSpacing.x3),

          // Confirm Password Field
          TextfieldLabel(
            label: "Konfirmasi Password",
            hintText: "Ulangi password",
            controller: controller.confirmPasswordController,
            obscureText: true,
            showPasswordToggle: true,
            prefixIcon: Icon(Icons.lock_outline),
            validator: controller.validateConfirmPassword,
          ),

          SizedBox(height: AppSpacing.x6),

          // Register Button
          Obx(
            () => SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: controller.isLoading.value
                    ? null
                    : controller.register,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.x2),
                  ),
                ),
                child: controller.isLoading.value
                    ? CircularProgressIndicator(color: Colors.white)
                    : Text(
                        'Daftar',
                        style: AppFonts.bodyLarge.copyWith(
                          color: Colors.white,
                          fontWeight: AppFonts.semiBold,
                        ),
                      ),
              ),
            ),
          ),

          SizedBox(height: AppSpacing.x4),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Sudah punya akun? ",
                style: AppFonts.bodyMedium.copyWith(color: Colors.grey[400]),
              ),
              GestureDetector(
                onTap: controller.toggleAuthMode,
                child: Text(
                  "Login di sini",
                  style: AppFonts.bodyMedium.copyWith(
                    color: AppColors.primaryGreen,
                    fontWeight: AppFonts.medium,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
