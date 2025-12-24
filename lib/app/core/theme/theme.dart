import 'package:flutter/material.dart';
import 'package:trackr_app/app/core/theme/app_colors.dart';
import 'font.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      fontFamily: AppFonts.poppins,
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: AppColors.primaryGreen,
        selectionColor: AppColors.primaryGreen.withOpacity(0.3),
        selectionHandleColor: AppColors.primaryGreen,
      ),
      textTheme: TextTheme(
        headlineLarge: AppFonts.heading1,
        headlineMedium: AppFonts.heading2,
        headlineSmall: AppFonts.heading3,
        bodyLarge: AppFonts.bodyLarge,
        bodyMedium: AppFonts.bodyMedium,
        bodySmall: AppFonts.bodySmall,
        labelSmall: AppFonts.caption,
      ),
      useMaterial3: true,
    );
  }
}
