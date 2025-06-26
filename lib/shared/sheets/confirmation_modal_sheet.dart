import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/shared/shared.dart';

/// A modal sheet widget for displaying confirmation modals.
///
/// This widget displays a title, description, and two buttons for confirming
/// or canceling an action. It can also display a leading widget.
class ConfirmationModalSheet extends StatelessWidget {
  /// Creates a [ConfirmationModalSheet].
  ///
  /// The [title], [description], [onConfirm],
  /// and [onCancel] parameters are required.
  const ConfirmationModalSheet({
    required this.title,
    required this.description,
    required this.onConfirm,
    required this.onCancel,
    this.color,
    this.isLoading,
    super.key,
  });

  /// Creates a [ConfirmationModalSheet] in an deletion state.
  ///
  /// The [context], [title], [description], [onConfirm],
  /// and [onCancel] parameters are required.
  /// The modal sheet will have an error color scheme.
  factory ConfirmationModalSheet.deletion({
    required BuildContext context,
    required String title,
    required String description,
    required void Function() onConfirm,
    required void Function() onCancel,
    bool? isLoading,
  }) {
    return ConfirmationModalSheet(
      title: title,
      description: description,
      onConfirm: onConfirm,
      onCancel: onCancel,
      color: context.error,
      isLoading: isLoading,
    );
  }

  /// The title of the modal sheet.
  final String title;

  /// The description of the modal sheet.
  final String description;

  /// The callback that is called when the confirm button is tapped.
  final void Function() onConfirm;

  /// The callback that is called when the cancel button is tapped.
  final void Function() onCancel;

  /// The background color of the button.
  ///
  /// If this is null, the default button color will be used.
  final Color? color;

  /// The loading state of the confirm button
  final bool? isLoading;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: isLoading ?? false,
      child: ModalSheetWrapper(
        title: title,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              description,
              textAlign: TextAlign.center,
              style: context.bodyMedium,
            ),
            const SizedBox(height: AppDimens.x2s),
            PrimaryButton(
              onPressed: onConfirm,
              text: context.l10n.english,
              color: color,
              isLoading: isLoading ?? false,
            ),
            const SizedBox(height: AppDimens.x4s),
            PrimaryOutlinedButton(
              onPressed: onCancel,
              text: context.l10n.english,
            ),
          ],
        ),
      ),
    );
  }
}
