import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trackr_app/app/core/theme/app_colors.dart';
import 'package:trackr_app/app/core/theme/font.dart';
import 'package:trackr_app/app/core/values/app_spacing.dart';
import 'package:trackr_app/app/core/widget/panara_info_dialog.dart';
import 'package:trackr_app/app/core/widget/primary_button.dart';
import 'package:trackr_app/app/core/widget/textfield_label.dart';
import 'package:trackr_app/app/routes/app_pages.dart';

import '../controllers/forgot_password_controller.dart';

class ForgotPasswordView extends GetView<ForgotPasswordController> {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: true,
        backgroundColor: AppColors.primaryGreen,
        iconTheme: IconThemeData(color: Colors.white),
        title: Text(
          "Lupa Password",
          style: AppFonts.heading2.copyWith(color: Colors.white),
        ),
      ),
      body: Column(
        children: [
          // Header Section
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
                      "Reset Password Anda",
                      style: AppFonts.heading1.copyWith(color: Colors.white),
                    ),
                    SizedBox(height: AppSpacing.x2),
                    Text(
                      "Masukkan email Anda dan kami akan mengirimkan kode verifikasi untuk reset password.",
                      style: AppFonts.bodyMedium.copyWith(
                        color: Colors.white70,
                        height: 1.4,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Form Section
          Expanded(
            flex: 8,
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.x3),
                child: Column(
                  children: [
                    SizedBox(height: AppSpacing.x2),

                    Obx(() {
                      // Handle send success
                      if (controller.sendSuccess.value) {
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          showInfoDialog(
                            context,
                            title: "Email Terkirim!",
                            message:
                                "Kode verifikasi telah dikirim ke email Anda. Silahkan cek inbox atau spam folder.",
                            onOk: controller.handleSendSuccess,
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
                          // Email Field
                          TextfieldLabel(
                            controller: controller.emailController,
                            label: "Email",
                            hintText: "Masukkan email Anda",
                            keyboardType: TextInputType.emailAddress,
                            prefixIcon: Icon(Icons.email),
                            validator: controller.validateEmail,
                          ),

                          SizedBox(height: AppSpacing.x5),

                          // Send Reset Email Button
                          Obx(
                            () => PrimaryButton(
                              text: "Kirim Kode Reset",
                              onPressed: controller.sendResetEmail,
                              isLoading: controller.isLoading.value,
                            ),
                          ),

                          SizedBox(height: AppSpacing.x4),

                          // Back to login
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Ingat password? ",
                                style: AppFonts.bodyMedium.copyWith(
                                  color: Colors.grey[400],
                                ),
                              ),
                              GestureDetector(
                                onTap: () => Get.offAllNamed(Routes.AUTH),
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
