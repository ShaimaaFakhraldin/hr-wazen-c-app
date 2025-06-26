import 'package:hr_wazen/core/core.dart';
import 'package:flutter/material.dart';

class ThemeTypography {
  static TextTheme getLocalizedTextTheme() {
    return TextTheme(
      displayLarge: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 40,
        color: ThemeColors.onBackground,
      ).selectLocaleFont(),
      displayMedium: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 32,
        color: ThemeColors.onBackground,
      ).selectLocaleFont(),
      displaySmall: const TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 28,
        color: ThemeColors.onBackground,
      ).selectLocaleFont(),
      titleLarge: const TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 24,
        color: ThemeColors.onSurface,
      ).selectLocaleFont(),
      titleMedium: const TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 20,
        color: ThemeColors.onSurface,
      ).selectLocaleFont(),
      titleSmall: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 14,
        color: ThemeColors.onSurface,
      ).selectLocaleFont(),
      bodyLarge: const TextStyle(
        fontWeight: FontWeight.normal,
        fontSize: 16,
        color: ThemeColors.onSurface,
      ).selectLocaleFont(),
      bodyMedium: const TextStyle(
        fontWeight: FontWeight.normal,
        fontSize: 14,
        color: ThemeColors.onSurface,
      ).selectLocaleFont(),
      bodySmall: const TextStyle(
        fontWeight: FontWeight.normal,
        fontSize: 12,
        color: ThemeColors.onSurface,
      ).selectLocaleFont(),
      labelLarge: const TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 14,
        color: ThemeColors.onSurface,
      ).selectLocaleFont(),
      labelMedium: const TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 12,
        color: ThemeColors.onSurface,
      ).selectLocaleFont(),
      labelSmall: const TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 10,
        color: ThemeColors.onSurface,
      ).selectLocaleFont(),
    );
  }

  // Additional styles for buttons or captions
  static TextStyle getButton1() {
    return const TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 16,
      color: ThemeColors.onPrimary,
    ).selectLocaleFont();
  }

  static TextStyle getButton2() {
    return const TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 14,
      color: ThemeColors.onSecondary,
    ).selectLocaleFont();
  }
}
