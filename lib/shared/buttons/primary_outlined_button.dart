import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';

/// A customizable primary outlined button widget.
///
/// This button can display a loading state and an error state.
/// with leading and trailing widgets.
/// The [PrimaryOutlinedButton] can be instantiated directly
/// or through the [PrimaryOutlinedButton.error]
/// factory constructor for an error state.
class PrimaryOutlinedButton extends StatelessWidget {
  /// Creates a [PrimaryOutlinedButton].
  ///
  /// The [onPressed] and [text] parameters are required.
  const PrimaryOutlinedButton({
    required this.onPressed,
    required this.text,
    this.isLoading = false,
    this.loadingText,
    this.width,
    this.height,
    this.color,
    this.borderRadius,
    this.trailing = const SizedBox.shrink(),
    this.leading = const SizedBox.shrink(),
    super.key,
  });

  /// Creates a [PrimaryOutlinedButton] in an error state.
  ///
  /// The [onPressed], [context] and [text] parameters are required.
  factory PrimaryOutlinedButton.error({
    required BuildContext context,
    required String text,
    required void Function()? onPressed,
    double? width,
    double? height,
    Widget trailing = const SizedBox.shrink(),
    Widget leading = const SizedBox.shrink(),
  }) {
    return PrimaryOutlinedButton(
      onPressed: onPressed,
      text: text,
      width: width,
      height: height,
      color: context.error,
      trailing: trailing,
      leading: leading,
    );
  }

  /// The callback that is called when the button is tapped.
  ///
  /// If this is null, the button will be disabled.
  final void Function()? onPressed;

  /// The text to display on the button.
  final String text;

  /// Whether the button is in a loading state.
  ///
  /// Defaults to false.
  final bool isLoading;

  /// The text to display when the button is in a loading state.
  ///
  /// If this is null, a default loading text will be used.
  final String? loadingText;

  /// The background color of the button.
  ///
  /// If this is null, the default button color will be used.
  final Color? color;

  /// The corner radius of the button.
  ///
  /// If this is null, the theme's default button shape will be used.
  final double? borderRadius;

  /// The width of the button.
  ///
  /// If this is null, the button will take the full width available.
  final double? width;

  /// The width of the button.
  ///
  /// If this is null, the button will take the full height available.
  final double? height;

  /// The widget to display at the end of the button.
  ///
  /// Defaults to an empty widget.
  final Widget trailing;

  /// The widget to display at the start of the button.
  ///
  /// Defaults to an empty widget.
  final Widget leading;

  @override
  Widget build(BuildContext context) {
    final loadingText = this.loadingText ?? context.l10n.english;
    return IgnorePointer(
      ignoring: isLoading,
      child: SizedBox(
        width: width,
        height: height,
        child: OutlinedButton(
          onPressed: onPressed,
          style: (color != null || borderRadius != null)
              ? OutlinedButton.styleFrom(
                  backgroundColor: color,
                  shape: borderRadius != null
                      ? RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(borderRadius!),
                        )
                      : null,
                )
              : null,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [leading, Text(isLoading ? loadingText : text), trailing],
          ),
        ),
      ),
    );
  }
}
