import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/theme/theme_colors.dart';

/// Extension on BuildContext for quick theme typography access
extension ThemeTypographyExtension on BuildContext {
  /// Returns the text theme of the current context.
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// Returns the displayLarge text style of the current text theme.
  /// Default: fontWeight: FontWeight.bold, fontSize: 40,
  TextStyle? get displayLarge => textTheme.displayLarge;

  /// Returns the displayMedium text style of the current text theme.
  /// Default: fontWeight: FontWeight.bold, fontSize: 32,
  TextStyle? get displayMedium => textTheme.displayMedium;

  /// Returns the displaySmall text style of the current text theme.
  /// Default: fontWeight: FontWeight.w500, fontSize: 28,
  TextStyle? get displaySmall => textTheme.displaySmall;

  /// Returns the titleLarge text style of the current text theme.
  /// Default: fontWeight: FontWeight.w600, fontSize: 24,
  TextStyle? get titleLarge => textTheme.titleLarge;

  /// Returns the titleMedium text style of the current text theme.
  /// Default: fontWeight: FontWeight.w500, fontSize: 20,
  TextStyle? get titleMedium => textTheme.titleMedium;

  /// Returns the titleSmall text style of the current text theme.
  /// Default: fontWeight: FontWeight.bold, fontSize: 14,
  TextStyle? get titleSmall => textTheme.titleSmall;

  /// Returns the bodyLarge text style of the current text theme.
  /// Default: fontWeight: FontWeight.normal, fontSize: 16,
  TextStyle? get bodyLarge => textTheme.bodyLarge;

  /// Returns the bodyMedium text style of the current text theme.
  /// Default: fontWeight: FontWeight.normal, fontSize: 14,
  TextStyle? get bodyMedium => textTheme.bodyMedium;

  /// Returns the bodySmall text style of the current text theme.
  /// Default: fontWeight: FontWeight.normal, fontSize: 12,
  TextStyle? get bodySmall => textTheme.bodySmall;

  /// Returns the labelLarge text style of the current text theme.
  /// Default: fontWeight: FontWeight.w600, fontSize: 14,
  TextStyle? get labelLarge => textTheme.labelLarge;

  /// Returns the labelMedium text style of the current text theme.
  /// Default: fontWeight: FontWeight.w500, fontSize: 12,
  TextStyle? get labelMedium => textTheme.labelMedium;

  /// Returns the labelSmall text style of the current text theme.
  /// Default: fontWeight: FontWeight.w500, fontSize: 10,
  TextStyle? get labelSmall => textTheme.labelSmall;
}

/// Extension on BuildContext for quick theme color access
extension ThemeColorExtension on BuildContext {
  ThemeData get theme => Theme.of(this);

  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  // Primary Colors
  Color get primary => colorScheme.primary;

  Color get onPrimary => colorScheme.onPrimary;

  Color get primaryContainer => colorScheme.primaryContainer;

  Color get onPrimaryContainer => colorScheme.onPrimaryContainer;

  // Secondary Colors
  Color get secondary => colorScheme.secondary;

  Color get onSecondary => colorScheme.onSecondary;

  Color get secondaryContainer => colorScheme.secondaryContainer;

  Color get onSecondaryContainer => colorScheme.onSecondaryContainer;

  // Tertiary Colors
  Color get tertiary => colorScheme.tertiary;

  Color get onTertiary => colorScheme.onTertiary;

  Color get tertiaryContainer => colorScheme.tertiaryContainer;

  Color get onTertiaryContainer => colorScheme.onTertiaryContainer;

  // Error Colors
  Color get error => colorScheme.error;

  Color get onError => colorScheme.onError;

  Color get errorContainer => colorScheme.errorContainer;

  Color get onErrorContainer => colorScheme.onErrorContainer;

  // Surface Colors
  Color get surface => colorScheme.surface;

  Color get onSurface => colorScheme.onSurface;

  Color get surfaceVariant => colorScheme.surfaceContainerHighest;

  Color get onSurfaceVariant => colorScheme.onSurfaceVariant;

  Color get surfaceTint => colorScheme.surfaceTint;

  // Outline Colors
  Color get outline => colorScheme.outline;

  Color get outlineVariant => colorScheme.outlineVariant;

  // Shadow and Scrim
  Color get shadow => colorScheme.shadow;

  Color get scrim => colorScheme.scrim;

  // Inverse Colors
  Color get inverseSurface => colorScheme.inverseSurface;

  Color get onInverseSurface => colorScheme.onInverseSurface;

  Color get inversePrimary => colorScheme.inversePrimary;

  // Brightness
  Color get shimmerBase => colorScheme.brightness == Brightness.light
      ? Colors.grey[300]!
      : Colors.grey[700]!;

  Color get shimmerHighlight => colorScheme.brightness == Brightness.light
      ? Colors.grey[100]!
      : Colors.grey[500]!;

  Color get shimmerColor => isDarkMode ? Colors.grey[800]! : Colors.grey[100]!;

  // Common Color Combinations
  Color get dividerColor => Theme.of(this).dividerColor;

  Color get disabledColor => Theme.of(this).disabledColor;

  // Opacity Variations
  Color primaryWithOpacity(double opacity) => primary.withOpacity(opacity);

  Color secondaryWithOpacity(double opacity) => secondary.withOpacity(opacity);

  // Material States
  /// Returns a [WidgetStateProperty] for the primary color.
  WidgetStateProperty<Color> get primaryMaterial =>
      WidgetStateProperty.all(primary);

  /// Returns a [WidgetStateProperty] for the onPrimary color.
  WidgetStateProperty<Color> get onPrimaryMaterial =>
      WidgetStateProperty.all(onPrimary);

  // Common Color Combinations for Components
  Color get cardColor => surface;

  Color get scaffoldBackgroundColor => theme.scaffoldBackgroundColor;

  Color get appBarColor => surface;

  Color get bottomNavColor => surface;

  // State Colors
  Color get successColor => Colors.green;

  Color get warningColor => Colors.orange;

  Color get infoColor => Colors.blue;

  // Gradient Colors
  /// Returns a linear gradient using primary and primaryContainer colors.
  LinearGradient get primaryGradient => LinearGradient(
    colors: [primary, primaryContainer],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Returns a linear gradient using secondary and secondaryContainer colors.
  LinearGradient get secondaryGradient => LinearGradient(
    colors: [secondary, secondaryContainer],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

/// Extension for quick theme mode checks
extension ThemeModeExtensions on BuildContext {
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  bool get isLightMode => Theme.of(this).brightness == Brightness.light;

  Color get adaptiveBackground => isDarkMode ? Colors.black : Colors.white;

  Color get adaptiveText => isDarkMode ? Colors.white : Colors.black;

  Color get adaptiveBorderColor => isDarkMode ? Colors.white :Colors.grey.shade300;

  Color get adaptiveTextColorOnBackground => isDarkMode ? Colors.white :ThemeColors.grey;

  Color get adaptiveDropDownTextColor=> isDarkMode ? Colors.white :ThemeColors.primary;
  Color get adaptiveBgColor => isDarkMode ? Colors.black12 :ThemeColors.multiDropDownColor.withValues(alpha: 0.3);
  Color get adaptiveTabColor => isDarkMode ? Colors.black :AppColors.tabBarBackground;
  Color get adaptiveContainerIconColor => isDarkMode ? Colors.black :AppColors.boxBorderGray2;
  Color get adaptiveReportContainerColor => isDarkMode ? const Color(0xFF42D8C4)
      :const Color(0xFF00B5A6);

}
