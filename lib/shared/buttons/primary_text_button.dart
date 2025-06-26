import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';

/// A customizable primary text button widget.
///
/// This button can display a loading state and can be customized
/// with leading and trailing widgets.
class PrimaryTextButton extends StatelessWidget {
  /// Creates a [PrimaryTextButton].
  ///
  /// The [onPressed] and [text] parameters are required.
  const PrimaryTextButton({
    required this.onPressed,
    required this.text,
    this.isLoading = false,
    this.textStyles,
    this.loadingText,
    this.width,
    this.height,
    this.trailing = const SizedBox.shrink(),
    this.leading = const SizedBox.shrink(),
    super.key,
  });

  final TextStyle? textStyles;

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
        child: TextButton(
          onPressed: onPressed,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              leading,
              Text(isLoading ? loadingText : text, style: textStyles),
              trailing,
            ],
          ),
        ),
      ),
    );
  }
}
