import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/theme/theme_colors.dart';
import 'package:hr_wazen/core/theme/theme_typography.dart';

ThemeData lightTheme() {
  final textTheme = ThemeTypography.getLocalizedTextTheme();

  return ThemeData(
    // Primary color scheme
    primaryColor: ThemeColors.primary,
    primaryColorLight: ThemeColors.primaryLight,
    primaryColorDark: ThemeColors.primaryDark,
    scaffoldBackgroundColor: ThemeColors.surface,

    colorScheme: const ColorScheme(
      primary: ThemeColors.primary,
      primaryContainer: ThemeColors.primaryContainer,
      secondary: ThemeColors.secondary,
      secondaryContainer: ThemeColors.secondaryContainer,
      surface: ThemeColors.surface,
      error: ThemeColors.error,
      onPrimary: ThemeColors.onPrimary,
      onSecondary: ThemeColors.onSecondary,
      onSurface: ThemeColors.onSurface,
      onError: ThemeColors.onError,
      brightness: Brightness.light,
    ),

    // Typography
    textTheme: textTheme,
    dividerColor: ThemeColors.neutral300,
    // Appbar theme
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: false,
      iconTheme: IconThemeData(color: Colors.black),
      titleTextStyle: TextStyle(
        color: Colors.black,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),

    // Button styles
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ThemeColors.primary,
        disabledBackgroundColor: ThemeColors.neutral400,
        disabledForegroundColor: ThemeColors.primaryTextLight,
        foregroundColor: ThemeColors.onPrimary,
        textStyle: ThemeTypography.getButton1(),
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimens.x2s,
          vertical: AppDimens.x4s,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimens.buttonRadius),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: ThemeColors.secondary,
        textStyle: ThemeTypography.getButton2(),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: ThemeColors.primary),
        textStyle: ThemeTypography.getButton1(),
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimens.x2s,
          vertical: AppDimens.x4s,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimens.buttonRadius),
        ),
      ),
    ),

    // Input decoration theme
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimens.x4s),
        borderSide: const BorderSide(
          color: Color(0xFFF1ECEC),
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimens.x4s),
        borderSide: const BorderSide(
          color: Color(0xFFF1ECEC),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimens.x4s),
        borderSide: const BorderSide(
          color: Color(0xFFF1ECEC),
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimens.x4s),
        borderSide: const BorderSide(color: ThemeColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimens.x4s),
        borderSide: const BorderSide(color: ThemeColors.error),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimens.x4s),
        borderSide: const BorderSide(color: ThemeColors.boxBorderGray2),
      ),
      labelStyle: textTheme.bodyLarge?.copyWith(
        color: const Color(0xFF262422),
        fontWeight: FontWeight.w500,
      ),
      hintStyle: textTheme.bodyMedium?.copyWith(
        color: ThemeColors.neutral700,
        fontWeight: FontWeight.w500,
        height: 1.20,
        letterSpacing: 0.03,
      ),
      errorStyle: textTheme.bodySmall?.copyWith(color: ThemeColors.error),
      helperStyle: textTheme.bodySmall?.copyWith(
        color: ThemeColors.primaryLight,
      ),
      iconColor: ThemeColors.onSurface.withOpacity(0.6),
    ),

    // Toggle buttons theme
    toggleButtonsTheme: ToggleButtonsThemeData(
      color: ThemeColors.onSurface,
      selectedColor: ThemeColors.secondary,
      fillColor: ThemeColors.secondaryContainer,
      borderColor: ThemeColors.primary,
      selectedBorderColor: ThemeColors.primaryLight,
      borderRadius: BorderRadius.circular(AppDimens.borderRadius),
    ),

    // Card Theme
    cardTheme: CardThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimens.x3s),
      ),
      color: ThemeColors.onPrimary,
    ),

    // Checkbox theme
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? ThemeColors.primaryLight
            : ThemeColors.surface,
      ),
      checkColor: WidgetStateProperty.all(ThemeColors.surface),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimens.x6s),
      ),
    ),

    // Radio button theme
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? ThemeColors.secondary
            : ThemeColors.grey,
      ),
    ),

    // Bottom sheet theme
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: ThemeColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimens.x3s),
        ),
      ),
    ),

    // Tab bar theme
    tabBarTheme: TabBarThemeData(
      dividerHeight: 0,
      indicatorSize: TabBarIndicatorSize.tab,
      dividerColor: ThemeColors.grey,
      unselectedLabelColor: ThemeColors.grey,
      indicator: const UnderlineTabIndicator(
        borderSide: BorderSide(color: ThemeColors.secondary),
      ),
      labelStyle: textTheme.titleSmall?.copyWith(color: ThemeColors.secondary),
      unselectedLabelStyle: textTheme.bodyMedium,
    ),

    // Bottom navigation bar theme
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: ThemeColors.primarySemiDark,
      elevation: 0,
      selectedIconTheme: const IconThemeData(size: AppDimens.xs),
      selectedItemColor: ThemeColors.secondary,
      unselectedItemColor: ThemeColors.surface,
      unselectedIconTheme: const IconThemeData(size: AppDimens.x2s - 2),
      selectedLabelStyle: textTheme.labelMedium?.copyWith(
        color: ThemeColors.secondary,
      ),
      unselectedLabelStyle: textTheme.labelMedium?.copyWith(
        color: ThemeColors.surface,
      ),
      type: BottomNavigationBarType.fixed,
    ),

    // Dialog theme
    dialogTheme: DialogThemeData(
      backgroundColor: ThemeColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimens.x3s),
      ),
      titleTextStyle: textTheme.titleLarge?.copyWith(
        color: ThemeColors.onSurface,
      ),
      contentTextStyle: textTheme.bodyMedium,
    ),

    // Progress indicator theme
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: ThemeColors.secondary,
      circularTrackColor: ThemeColors.onSurface.withOpacity(0.2),
    ),
  );
}
