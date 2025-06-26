import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Extension on [TextStyle] to provide additional text styling functionality,
/// including font selection, weight modifiers, color modifiers, and more.
extension TextStyleFont on TextStyle {
  TextStyle selectLocaleFont() {
    return GoogleFonts.notoSans(textStyle: this);
  }

  /// Returns a bold version of the text style.
  TextStyle get bold => copyWith(fontWeight: FontWeight.bold);

  /// Returns a semi-bold [FontWeight.w600] version of the text style.
  TextStyle get semiBold => copyWith(fontWeight: FontWeight.w600);

  /// Returns a medium weight [FontWeight.w500] version of the text style.
  TextStyle get medium => copyWith(fontWeight: FontWeight.w500);

  /// Returns a normal weight version of the text style.
  TextStyle get normal => copyWith(fontWeight: FontWeight.normal);

  /// Returns a light weight version of the text style.
  TextStyle get light => copyWith(fontWeight: FontWeight.w300);

  /// Returns an italic version of the text style.
  TextStyle get italic => copyWith(fontStyle: FontStyle.italic);

  /// Applies a custom color to the text style.
  TextStyle withColor(Color color) => copyWith(color: color);

  /// Applies a custom font size to the text style.
  TextStyle withSize(double size) => copyWith(fontSize: size);

  /// Applies custom letter spacing to the text style.
  TextStyle withLetterSpacing(double spacing) =>
      copyWith(letterSpacing: spacing);

  /// Applies custom line height to the text style.
  TextStyle withLineHeight(double height) => copyWith(height: height);

  /// Applies a custom font family to the text style.
  TextStyle withFontFamily(String family) => copyWith(fontFamily: family);

  /// Applies an underline decoration to the text style.
  TextStyle withUnderline() => copyWith(decoration: TextDecoration.underline);

  /// Applies a strikethrough decoration to the text style.
  TextStyle withStrikethrough() =>
      copyWith(decoration: TextDecoration.lineThrough);

  /// Applies an overLine decoration to the text style.
  TextStyle withOverLine() => copyWith(decoration: TextDecoration.overline);

  /// Removes all text decorations from the text style.
  TextStyle withNoDecoration() => copyWith(decoration: TextDecoration.none);

  /// Applies a shadow effect to the text style.
  TextStyle withShadow({
    Color color = Colors.black,
    double blurRadius = 1.0,
    Offset offset = const Offset(1, 1),
  }) =>
      copyWith(
        shadows: [
          Shadow(
            color: color,
            blurRadius: blurRadius,
            offset: offset,
          ),
        ],
      );

  /// Combines the current text style with another text style.
  /// Properties from [other] override the current style's properties.
  /// Example:
  /// ```dart
  /// final baseStyle = TextStyle(fontSize: 16);
  /// final additionalStyle =
  /// TextStyle(fontSize: 24, fontWeight: FontWeight.bold);
  ///
  /// Text(
  ///   'Combined Text',
  ///   style: baseStyle.combine(additionalStyle),
  /// );
  /// ```
  TextStyle combine(TextStyle other) => copyWith(
        color: other.color,
        fontSize: other.fontSize,
        fontWeight: other.fontWeight,
        fontStyle: other.fontStyle,
        letterSpacing: other.letterSpacing,
        height: other.height,
        fontFamily: other.fontFamily,
        decoration: other.decoration,
        shadows: other.shadows,
      );
}
