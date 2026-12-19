import 'package:flutter/material.dart';

// ============================================================
// WARNA & TEMA APLIKASI SIPUSTAKA (LIGHT & DARK MODE)
// ============================================================

class AppColors {
  static const Color primary = Color(0xFF2E7D5B);
  static const Color accent = Color(0xFFF2A65A);
  static const Color background = Color(0xFFF7F5EF);
  static const Color textDark = Color(0xFF28352D);
  static const Color textGrey = Color(0xFF858A81);
  static const Color success = Color(0xFF00B894);
  static const Color warning = Color(0xFFFDA43C);
  static const Color danger = Color(0xFFFF6B6B);

  // Dark Mode palette
  static const Color darkBackground = Color(0xFF101A16);
  static const Color darkCard = Color(0xFF1B2922);
  static const Color darkInput = Color(0xFF26362D);
  static const Color darkText = Color(0xFFF2F4EC);

  static const LinearGradient mainGradient = LinearGradient(
    colors: [primary, accent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const List<Color> cardColors = [
    Color(0xFF2E7D5B),
    Color(0xFFF2A65A),
    Color(0xFF4F86C6),
    Color(0xFFBA6B55),
    Color(0xFF6F8F62),
    Color(0xFF8270A5),
  ];
}

class AppTheme {
  static OutlineInputBorder get _inputBorder => OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      );

  static ThemeData get light {
    return ThemeData(
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: AppColors.background,
      cardColor: Colors.white,
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.background,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        border: _inputBorder,
        enabledBorder: _inputBorder,
        focusedBorder: _inputBorder.copyWith(
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: _inputBorder.copyWith(
          borderSide: const BorderSide(color: AppColors.danger),
        ),
        focusedErrorBorder: _inputBorder.copyWith(
          borderSide: const BorderSide(color: AppColors.danger, width: 2),
        ),
      ),
    );
  }

  static ThemeData get dark {
    return ThemeData(
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.dark,
      ),
      scaffoldBackgroundColor: AppColors.darkBackground,
      cardColor: AppColors.darkCard,
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.darkInput,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        border: _inputBorder,
        enabledBorder: _inputBorder,
        focusedBorder: _inputBorder.copyWith(
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: _inputBorder.copyWith(
          borderSide: const BorderSide(color: AppColors.danger),
        ),
        focusedErrorBorder: _inputBorder.copyWith(
          borderSide: const BorderSide(color: AppColors.danger, width: 2),
        ),
      ),
    );
  }
}
