import 'package:flutter/material.dart';

class AppColors {
  // Christmas Theme Palette (Red, White, Green)
  static const Color christmasRed = Color(0xFFD42426);
  static const Color pineGreen = Color(0xFF165B33);
  static const Color white = Color(0xFFFFFFFF);
  static const Color surfaceLight = Color(0xFFF6F8F6);
  static const Color charcoal = Color(0xFF1A1A1A);
  static const Color darkGrey = Color(0xFF454A46);
  static const Color mediumGrey = Color(0xFF6F7671);
  static const Color border = Color(0xFFE0E6E1);
  static const Color starGold = Color(0xFFD99B26);
  static const Color redTint = Color(0xFFFDF0F0);
  static const Color greenTint = Color(0xFFEBF4EE);
}

class AppFormat {
  static String thb(num amount) {
    final int value = amount.round();
    final String raw = value.toString();
    final StringBuffer buffer = StringBuffer();
    for (int i = 0; i < raw.length; i++) {
      final int posFromEnd = raw.length - i;
      buffer.write(raw[i]);
      if (posFromEnd > 1 && posFromEnd % 3 == 1) {
        buffer.write(',');
      }
    }
    return '฿${buffer.toString()}';
  }
}

class AppTheme {
  static ThemeData get light {
    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.christmasRed,
      primary: AppColors.christmasRed,
      onPrimary: AppColors.white,
      secondary: AppColors.pineGreen,
      onSecondary: AppColors.white,
      surface: AppColors.white,
      onSurface: AppColors.charcoal,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.white,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.charcoal,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        surfaceTintColor: AppColors.white,
        centerTitle: false,
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.border,
        thickness: 1,
        space: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.pineGreen,
        contentTextStyle: const TextStyle(
          color: AppColors.white,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w800,
          color: AppColors.charcoal,
          letterSpacing: -0.3,
        ),
        titleLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: AppColors.charcoal,
        ),
        titleMedium: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w700,
          color: AppColors.charcoal,
        ),
        bodyMedium: TextStyle(
          fontSize: 13.5,
          color: AppColors.charcoal,
          height: 1.4,
        ),
        bodySmall: TextStyle(
          fontSize: 12,
          color: AppColors.mediumGrey,
          height: 1.3,
        ),
      ),
    );
  }
}
