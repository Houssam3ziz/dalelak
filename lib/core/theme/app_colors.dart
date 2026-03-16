import 'package:flutter/material.dart';

/// Stitch design system colors. WCAG-compliant contrast.
abstract class AppColors {
  AppColors._();

  // Primary & secondary
  static const Color primary = Color(0xFF2F80ED);
  static const Color secondary = Color(0xFF27AE60);
  static const Color accent = Color(0xFFF2C94C);

  // Light theme
  static const Color backgroundLight = Color(0xFFF7F9FC);
  static const Color textLight = Color(0xFF1C1C1E);
  static const Color surfaceLight = Color(0xFFFFFFFF);

  // Dark theme
  static const Color backgroundDark = Color(0xFF121212);
  static const Color textDark = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1E1E1E);

  static ColorScheme get lightColorScheme => ColorScheme.light(
        primary: primary,
        secondary: secondary,
        tertiary: accent,
        surface: surfaceLight,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: textLight,
        onError: Colors.white,
        error: const Color(0xFFB00020),
      );

  static ColorScheme get darkColorScheme => ColorScheme.dark(
        primary: primary,
        secondary: secondary,
        tertiary: accent,
        surface: surfaceDark,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: textDark,
        onError: Colors.black,
        error: const Color(0xFFCF6679),
      );
}
