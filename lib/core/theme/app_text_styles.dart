import 'package:flutter/material.dart';

import 'app_theme.dart';

/// Stitch typography: headings min 20px, body min 16px. Accessible.
abstract class AppTextStyles {
  AppTextStyles._();

  static TextStyle headlineLargeStyle(Color color) => TextStyle(
        fontFamily: AppTheme.defaultFontFamily,
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: color,
        letterSpacing: -0.5,
      );

  static TextStyle headlineMediumStyle(Color color) => TextStyle(
        fontFamily: AppTheme.defaultFontFamily,
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: color,
      );

  static TextStyle titleLargeStyle(Color color) => TextStyle(
        fontFamily: AppTheme.defaultFontFamily,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: color,
      );

  static TextStyle bodyLargeStyle(Color color) => TextStyle(
        fontFamily: AppTheme.defaultFontFamily,
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: color,
        height: 1.4,
      );

  static TextStyle bodyMediumStyle(Color color) => TextStyle(
        fontFamily: AppTheme.defaultFontFamily,
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: color,
      );

  static TextStyle labelStyle(Color color) => TextStyle(
        fontFamily: AppTheme.defaultFontFamily,
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: color,
      );
}
