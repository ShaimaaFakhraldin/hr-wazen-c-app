import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/theme/theme_colors.dart';
import 'package:hr_wazen/core/theme/theme_typography.dart';

ThemeData darkTheme() {
  final textTheme = ThemeTypography.getLocalizedTextTheme().apply(
    bodyColor: ThemeColors.darkOnBackground,
    displayColor: ThemeColors.darkOnBackground,
  );

  return ThemeData(
    fontFamily: 'BahijTheSansArabic',
    brightness: Brightness.dark,
    primaryColor: ThemeColors.darkPrimary,
    primaryColorLight: ThemeColors.primary,
    primaryColorDark: ThemeColors.primaryDark,
    scaffoldBackgroundColor: ThemeColors.darkBackground,
    colorScheme: const ColorScheme.dark(
      primary: ThemeColors.darkPrimary,
      primaryContainer: ThemeColors.primaryContainer,
      secondary: ThemeColors.darkSecondary,
      secondaryContainer: ThemeColors.secondaryContainer,
      surface: ThemeColors.darkSurface,
      error: ThemeColors.error,
      onSurface: ThemeColors.darkOnSurface,
      onError: ThemeColors.onError,
    ),
    textTheme: textTheme,
    dividerColor: ThemeColors.neutral300,
    appBarTheme: AppBarTheme(
      elevation: 0,
      centerTitle: false,
      backgroundColor: ThemeColors.darkSurface,
      iconTheme: const IconThemeData(color: ThemeColors.darkOnSurface),
      titleTextStyle: textTheme.titleLarge?.copyWith(
        color: ThemeColors.darkOnSurface,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ThemeColors.darkPrimary,
        disabledBackgroundColor: ThemeColors.darkNeutral400,
        disabledForegroundColor: ThemeColors.darkOnPrimary,
        foregroundColor: ThemeColors.darkOnPrimary,
        maximumSize: const Size(double.infinity, 56),
        minimumSize: const Size(double.infinity, 56),
        textStyle: ThemeTypography.getButton1(),
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimens.x2s,
          vertical: AppDimens.x4s,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimens.fL),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: ThemeColors.darkSecondary,
        textStyle: ThemeTypography.getButton2(),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: ThemeColors.darkPrimary),
        textStyle: ThemeTypography.getButton1(),
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimens.x2s,
          vertical: AppDimens.x4s,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimens.rButton),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: ThemeColors.darkSurface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimens.x4s),
        borderSide: const BorderSide(color: ThemeColors.darkNeutral400),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimens.x4s),
        borderSide: const BorderSide(color: ThemeColors.darkNeutral400),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimens.x4s),
        borderSide: const BorderSide(color: ThemeColors.darkSecondary),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimens.x4s),
        borderSide: const BorderSide(color: ThemeColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimens.x4s),
        borderSide: const BorderSide(color: ThemeColors.error),
      ),
      labelStyle: textTheme.bodyLarge?.copyWith(color: ThemeColors.neutral300),
      hintStyle: textTheme.bodyMedium?.copyWith(color: ThemeColors.neutral200),
      errorStyle: textTheme.bodySmall?.copyWith(color: ThemeColors.error),
    ),
    cardTheme: CardThemeData(
      color: ThemeColors.darkSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimens.x3s),
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? ThemeColors.primaryLight
            : ThemeColors.surface,
      ),
      checkColor: WidgetStateProperty.all(ThemeColors.primaryLight),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimens.x6s),
      ),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? ThemeColors.darkSecondary
            : ThemeColors.darkNeutral700,
      ),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: ThemeColors.darkSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimens.x3s),
        ),
      ),
    ),
    tabBarTheme: TabBarThemeData(
      dividerHeight: 0,
      indicatorSize: TabBarIndicatorSize.tab,
      dividerColor: ThemeColors.darkNeutral700,
      unselectedLabelColor: ThemeColors.darkNeutral700,
      indicator: const UnderlineTabIndicator(
        borderSide: BorderSide(color: ThemeColors.darkSecondary),
      ),
      labelStyle: textTheme.titleSmall?.copyWith(
        color: ThemeColors.darkSecondary,
      ),
      unselectedLabelStyle: textTheme.bodyMedium,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: ThemeColors.darkSurface,
      selectedItemColor: ThemeColors.darkPrimary,
      unselectedItemColor: ThemeColors.darkOnSurface.withOpacity(0.7),
      selectedIconTheme: const IconThemeData(size: AppDimens.xs),
      unselectedIconTheme: const IconThemeData(size: AppDimens.x2s - 2),
      selectedLabelStyle: textTheme.labelMedium?.copyWith(
        color: ThemeColors.darkPrimary,
      ),
      unselectedLabelStyle: textTheme.labelMedium?.copyWith(
        color: ThemeColors.darkOnSurface.withOpacity(0.7),
      ),
      type: BottomNavigationBarType.fixed,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: ThemeColors.darkSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimens.x3s),
      ),
      titleTextStyle: textTheme.titleLarge?.copyWith(
        color: ThemeColors.darkOnSurface,
      ),
      contentTextStyle: textTheme.bodyMedium,
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: ThemeColors.darkSecondary,
      circularTrackColor: ThemeColors.darkOnSurface.withOpacity(0.2),
    ),
  );
}
