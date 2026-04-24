import 'package:flutter/material.dart';

class AppColors {
  static const Color primary    = Color(0xFF1B4B8A);
  static const Color accent     = Color(0xFFE07030);
  static const Color background = Color(0xFFF5F5F5);
  static const Color white      = Color(0xFFFFFFFF);
  static const Color darkText   = Color(0xFF1A1A1A);
  static const Color greyText   = Color(0xFF888888);
  static const Color lightBlue  = Color(0xFFE8EEF8);
  static const Color border     = Color(0xFFE8E8E8);
  static const Color red        = Color(0xFFE53935);
  static const Color green      = Color(0xFF2E7D32);
  static const Color star       = Color(0xFFF5A623);
}

class AppTheme {
  static ThemeData get theme => ThemeData(
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.white,
      foregroundColor: AppColors.darkText,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: AppColors.darkText,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      iconTheme: IconThemeData(color: AppColors.darkText),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12)
        ),
        minimumSize: const Size(double.infinity, 52),
        elevation: 0,
        textStyle: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.border, width: 0.8),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.border, width: 0.8),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
      ),
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      hintStyle:
      const TextStyle(color: AppColors.greyText, fontSize: 13),
    ),
  );
}
