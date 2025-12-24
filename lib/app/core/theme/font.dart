import 'package:flutter/material.dart';

class AppFonts {
  static const String poppins = 'Poppins';

  // Font weights
  static const FontWeight light = FontWeight.w300;
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;

  // Text styles
  static TextStyle get heading1 =>
      const TextStyle(fontFamily: poppins, fontSize: 32, fontWeight: bold);

  static TextStyle get heading2 =>
      const TextStyle(fontFamily: poppins, fontSize: 24, fontWeight: semiBold);

  static TextStyle get heading3 =>
      const TextStyle(fontFamily: poppins, fontSize: 20, fontWeight: semiBold);

  static TextStyle get bodyLarge =>
      const TextStyle(fontFamily: poppins, fontSize: 16, fontWeight: regular);

  static TextStyle get bodyMedium =>
      const TextStyle(fontFamily: poppins, fontSize: 14, fontWeight: regular);

  static TextStyle get bodySmall =>
      const TextStyle(fontFamily: poppins, fontSize: 12, fontWeight: regular);

  static TextStyle get caption =>
      const TextStyle(fontFamily: poppins, fontSize: 10, fontWeight: regular);
}
