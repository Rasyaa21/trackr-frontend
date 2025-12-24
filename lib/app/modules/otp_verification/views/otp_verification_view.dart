import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:trackr_app/app/core/theme/app_colors.dart';
import 'package:trackr_app/app/core/theme/font.dart';
import 'package:trackr_app/app/core/values/app_spacing.dart';
import 'package:trackr_app/app/core/widget/panara_info_dialog.dart';
import 'package:trackr_app/app/core/widget/primary_button.dart';
import 'package:trackr_app/app/routes/app_pages.dart';

import '../controllers/otp_verification_controller.dart';

class OtpVerificationView extends GetView<OtpVerificationController> {
  const OtpVerificationView({super.key});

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
          "Verifikasi Email",
          style: AppFonts.heading2.copyWith(color: Colors.white),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            flex: 3,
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
                      "Masukkan Kode Verifikasi",
                      style: AppFonts.heading1.copyWith(color: Colors.white),
                    ),
                    SizedBox(height: AppSpacing.x2),
                    Text(
                      "Kami telah mengirimkan kode 6 digit ke email:",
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

          Expanded(
            flex: 8,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.x3),
              child: Column(
                children: [
                  SizedBox(height: AppSpacing.x4),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(6, (index) {
                      return _buildOtpField(index);
                    }),
                  ),

                  SizedBox(height: AppSpacing.x8),

                  _buildResendSection(),

                  Spacer(),

                  Obx(() {
                    if (controller.verificationSuccess.value) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        showInfoDialog(
                          context,
                          title: "Verifikasi Berhasil!",
                          message:
                              "Email Anda telah berhasil diverifikasi. Selamat datang!",
                          onOk: controller.handleVerificationSuccess,
                        );
                      });
                    }

                    if (controller.resendSuccess.value) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        showInfoDialog(
                          context,
                          title: "Kode Terkirim!",
                          message:
                              "Kode OTP baru telah dikirim ke email Anda. Silahkan cek inbox atau spam folder.",
                          onOk: controller.handleResendSuccess,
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

                  Obx(
                    () => PrimaryButton(
                      text: "Verifikasi",
                      onPressed: controller.verifyOtp,
                      isLoading: controller.isLoading.value,
                    ),
                  ),

                  SizedBox(height: AppSpacing.x4),

                  GestureDetector(
                    onTap: () => Get.offAllNamed(Routes.AUTH),
                    child: Text(
                      "Kembali ke Login",
                      style: AppFonts.bodyMedium.copyWith(
                        color: AppColors.primaryGreen,
                        fontWeight: AppFonts.medium,
                      ),
                    ),
                  ),

                  SizedBox(height: AppSpacing.x5),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOtpField(int index) {
    return SizedBox(
      width: 50,
      height: 55,
      child: RawKeyboardListener(
        focusNode: FocusNode(),
        onKey: (RawKeyEvent event) {
          if (event is RawKeyDownEvent) {
            if (event.logicalKey == LogicalKeyboardKey.backspace) {
              if (controller.otpControllers[index].text.isEmpty && index > 0) {
                controller.focusNodes[index - 1].requestFocus();
                controller.otpControllers[index - 1].clear();
              }
            }
          }
        },
        child: TextFormField(
          controller: controller.otpControllers[index],
          focusNode: controller.focusNodes[index],
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          maxLength: 1,
          style: AppFonts.heading2.copyWith(
            color: Colors.white,
            fontWeight: AppFonts.bold,
          ),
          inputFormatters: [
            LengthLimitingTextInputFormatter(1),
            UpperCaseTextFormatter(),
          ],
          onChanged: (value) {
            if (value.isNotEmpty) {
              controller.onOtpChanged(index, value);
            }
          },
          onTap: () {
            controller.otpControllers[index].selection = TextSelection(
              baseOffset: 0,
              extentOffset: controller.otpControllers[index].text.length,
            );
          },
          decoration: InputDecoration(
            contentPadding: EdgeInsets.zero,
            counterText: '',
            filled: true,
            fillColor: Colors.grey[900],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.x2),
              borderSide: BorderSide(color: Colors.grey[600]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.x2),
              borderSide: BorderSide(color: Colors.grey[600]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.x2),
              borderSide: BorderSide(color: AppColors.primaryGreen, width: 2),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResendSection() {
    return Obx(() {
      final canResend = controller.canResend.value;
      final remainingTime = controller.remainingTime.value;
      final resendLoading = controller.resendLoading.value;

      return Column(
        children: [
          if (!canResend) ...[
            Text(
              "Kirim ulang kode dalam:",
              style: AppFonts.bodyMedium.copyWith(color: Colors.grey[400]),
            ),
            SizedBox(height: AppSpacing.x1),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.x3,
                vertical: AppSpacing.x1,
              ),
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(AppSpacing.x2),
              ),
              child: Text(
                "${remainingTime}s",
                style: AppFonts.bodyLarge.copyWith(
                  color: AppColors.primaryGreen,
                  fontWeight: AppFonts.bold,
                ),
              ),
            ),
          ] else ...[
            Text(
              "Tidak menerima kode?",
              style: AppFonts.bodyMedium.copyWith(color: Colors.grey[400]),
            ),
            SizedBox(height: AppSpacing.x2),
            GestureDetector(
              onTap: resendLoading ? null : controller.resendOtp,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.x4,
                  vertical: AppSpacing.x2,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.primaryGreen),
                  borderRadius: BorderRadius.circular(AppSpacing.x2),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (resendLoading) ...[
                      SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          color: AppColors.primaryGreen,
                          strokeWidth: 2,
                        ),
                      ),
                      SizedBox(width: AppSpacing.x2),
                    ] else ...[
                      Icon(
                        Icons.refresh,
                        color: AppColors.primaryGreen,
                        size: 18,
                      ),
                      SizedBox(width: AppSpacing.x2),
                    ],
                    Text(
                      "Kirim Ulang",
                      style: AppFonts.bodyMedium.copyWith(
                        color: AppColors.primaryGreen,
                        fontWeight: AppFonts.medium,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      );
    });
  }
}

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    return newValue.copyWith(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}
