import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';

/// A customizable primary button widget.
///
/// This button can display a loading state,
/// an error state, and can be customized
/// with leading and trailing widgets.
///
/// The [PrimaryButton] can be instantiated directly
/// or through the [PrimaryButton.error] factory constructor for an error state.
class PrimaryButton extends StatelessWidget {
  /// Creates a [PrimaryButton].
  ///
  /// The [onPressed] and [text] parameters are required.
  const PrimaryButton({
    required this.onPressed,
    required this.text,
    this.isLoading = false,
    this.loadingText,
    this.color,
    this.width,
    this.height,
    this.borderRadius,
    this.trailing = const SizedBox.shrink(),
    this.leading = const SizedBox.shrink(),
    super.key,
  });

  /// Creates a [PrimaryButton] in an error state.
  ///
  /// The [onPressed], [context] and [text] parameters are required.
  factory PrimaryButton.error({
    required BuildContext context,
    required String text,
    required void Function()? onPressed,
    double? width,
    double? height,
    bool isLoading = false,
    Widget trailing = const SizedBox.shrink(),
    Widget leading = const SizedBox.shrink(),
  }) {
    return PrimaryButton(
      onPressed: onPressed,
      text: text,
      width: width,
      height: height,
      isLoading: isLoading,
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
    final loadingText = this.loadingText ?? context.l10n.buttonProcessingText;
    return IgnorePointer(
      ignoring: isLoading,
      child: SizedBox(
        height: height,
        width: width,
        child: ElevatedButton(
          onPressed: onPressed,
          style: (color != null || borderRadius != null)
              ? ElevatedButton.styleFrom(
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
            children: [
              leading,
              Text(
                isLoading ? loadingText : text,
                style: context.labelMedium?.copyWith(color: Colors.white),
              ),
              trailing,
            ],
          ),
        ),
      ),
    );
  }
}
