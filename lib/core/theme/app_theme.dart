import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

/// Stitch design system: light/dark themes, 16–24 radius, WCAG contrast.
abstract class AppTheme {
  AppTheme._();

  static const double radiusCard = 16.0;
  static const double radiusButton = 20.0;

  static const String _defaultFontFamily = 'Alexandria';
  static String get defaultFontFamily => _defaultFontFamily;

  static ThemeData get lightTheme {
    final c = AppColors.lightColorScheme;
    return ThemeData(
      useMaterial3: true,
      fontFamily: _defaultFontFamily,
      colorScheme: c,
      scaffoldBackgroundColor: AppColors.backgroundLight,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.backgroundLight,
        foregroundColor: AppColors.textLight,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      cardTheme: CardThemeData(
        color: AppColors.surfaceLight,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusCard),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusButton),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusCard),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      textTheme: _textTheme(AppColors.textLight),
    );
  }

  static ThemeData get darkTheme {
    final c = AppColors.darkColorScheme;
    return ThemeData(
      useMaterial3: true,
      fontFamily: _defaultFontFamily,
      colorScheme: c,
      scaffoldBackgroundColor: AppColors.backgroundDark,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.backgroundDark,
        foregroundColor: AppColors.textDark,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),
      cardTheme: CardThemeData(
        color: AppColors.surfaceDark,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusCard),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusButton),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusCard),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      textTheme: _textTheme(AppColors.textDark),
    );
  }

  static TextTheme _textTheme(Color color) {
    return TextTheme(
      headlineLarge: AppTextStyles.headlineLargeStyle(color),
      headlineMedium: AppTextStyles.headlineMediumStyle(color),
      titleLarge: AppTextStyles.titleLargeStyle(color),
      bodyLarge: AppTextStyles.bodyLargeStyle(color),
      bodyMedium: AppTextStyles.bodyMediumStyle(color),
      labelLarge: AppTextStyles.labelStyle(color),
    );
  }
}
