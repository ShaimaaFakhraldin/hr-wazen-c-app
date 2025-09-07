import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/shared/shared.dart';

/// A custom alert dialog widget.
class CustomAlertDialog extends StatelessWidget {
  /// Creates a [CustomAlertDialog].
  ///
  /// The [title], [description], [onConfirm],
  /// and [confirmText] parameters are required.
  const CustomAlertDialog({
    required this.onConfirm,
    required this.confirmText,
    this.title,
    this.description,
    this.onCancel,
    this.leading,
    this.descriptionMaxLines,
    this.isDismissible = true,
    super.key,
  });

  /// The title of the alert dialog.
  final String? title;

  /// The description of the alert dialog.
  final String? description;

  /// The callback that is called when the confirm button is tapped.
  final void Function() onConfirm;

  /// The callback that is called when the cancel button is tapped.
  final void Function()? onCancel;

  /// The leading widget of the alert dialog that appears on top.
  final Widget? leading;

  /// The text for the confirm button.
  final String confirmText;

  /// The max lines for description text
  final int? descriptionMaxLines;

  /// Indicates if the dialog can be dismissed or no
  final bool isDismissible;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !isDismissible,
      child: AlertDialog(
        actionsAlignment: MainAxisAlignment.center,
        title: leading,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title ?? '',
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: context.titleLarge,
            ),
            const SizedBox(height: AppDimens.x5s),
            Text(
              description ?? '',
              textAlign: TextAlign.center,
              maxLines: descriptionMaxLines,
              style: context.bodyMedium,
            ),
          ],
        ),
        actions: [
          PrimaryButton(onPressed: onConfirm, text: confirmText),
          if (onCancel != null) ...[
            const SizedBox(height: AppDimens.x5s),
            PrimaryOutlinedButton(
              onPressed: onCancel,
              text: context.l10n.english,
            ),
          ],
        ],
      ),
    );
  }
}
