import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trackr_app/app/core/theme/app_colors.dart';
import 'package:trackr_app/app/core/theme/font.dart';
import 'package:trackr_app/app/core/values/app_spacing.dart';
import 'package:trackr_app/app/core/widget/panara_info_dialog.dart';
import 'package:trackr_app/app/core/widget/primary_button.dart';
import 'package:trackr_app/app/core/widget/textfield_label.dart';

import '../controllers/reset_password_controller.dart';

class ResetPasswordView extends GetView<ResetPasswordController> {
  const ResetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.primaryGreen,
        title: Text(
          "Reset Password",
          style: AppFonts.heading2.copyWith(color: Colors.white),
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
                    Text(
                      "Buat Password Baru",
                      style: AppFonts.heading1.copyWith(color: Colors.white),
                    ),
                    SizedBox(height: AppSpacing.x2),
                    Text(
                      "Masukkan password baru untuk akun:",
                      style: AppFonts.bodyMedium.copyWith(
                        color: Colors.white70,
                      ),
                    ),
                    SizedBox(height: AppSpacing.x1),
                    Text(
                      controller.email,
                      style: AppFonts.bodyLarge.copyWith(
                        color: Colors.white,
                        fontWeight: AppFonts.semiBold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Form Section
          Expanded(
            flex: 7,
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.x3),
                child: Column(
                  children: [
                    SizedBox(height: AppSpacing.x4),

                    // Success/Error listeners with Obx
                    Obx(() {
                      // Handle reset success
                      if (controller.resetSuccess.value) {
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          showInfoDialog(
                            context,
                            title: "Password Berhasil Direset!",
                            message:
                                "Password Anda telah berhasil diubah. Silahkan login dengan password baru Anda.",
                            onOk: controller.handleResetSuccess,
                          );
                        });
                      }

                      // Handle errors
                      if (controller.errorMessage.value.isNotEmpty) {
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          showErrorDialog(
                            context,
                            title: "Terjadi Kesalahan",
                            message: controller.errorMessage.value,
                            onOk: controller.handleError,
                          );
                        });
                      }

                      return SizedBox.shrink();
                    }),

                    // Form
                    Form(
                      key: controller.formKey,
                      child: Column(
                        children: [
                          // New Password Field
                          TextfieldLabel(
                            label: "Password Baru",
                            hintText: "Masukkan password baru",
                            controller: controller.newPasswordController,
                            obscureText: true,
                            showPasswordToggle: true,
                            enablePasswordValidation: true,
                            prefixIcon: Icon(Icons.lock),
                            validator: controller.validateNewPassword,
                          ),

                          SizedBox(height: AppSpacing.x3),

                          // Confirm Password Field
                          TextfieldLabel(
                            label: "Konfirmasi Password",
                            hintText: "Ulangi password baru",
                            controller: controller.confirmPasswordController,
                            obscureText: true,
                            showPasswordToggle: true,
                            prefixIcon: Icon(Icons.lock_outline),
                            validator: controller.validateConfirmPassword,
                          ),

                          SizedBox(height: AppSpacing.x8),

                          // Reset Password Button
                          Obx(
                            () => PrimaryButton(
                              text: "Reset Password",
                              onPressed: controller.resetPassword,
                              isLoading: controller.isLoading.value,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
