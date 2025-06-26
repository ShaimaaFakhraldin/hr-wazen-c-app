import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';

/// A modal sheet widget for displaying default modals.
///
/// It is used to unify the modal sheet across the app.
/// This widget displays a title and a child widget.
/// Use [isExpanded] to determine if the modal sheet should be expanded.
class ModalSheetWrapper extends StatelessWidget {
  /// Creates a [ModalSheetWrapper].
  ///
  /// The [title] and [child] parameter is required.
  const ModalSheetWrapper({
    required this.title,
    required this.child,
    this.isExpanded = false,
    this.leading,
    super.key,
  });

  /// The leading widget of the modal sheet.
  final String title;

  /// The content of the modal sheet
  final Widget child;

  /// If the modal sheet is expanded or not.
  final bool isExpanded;

  /// The leading widget of the modal sheet
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.theme.scaffoldBackgroundColor,
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.x2s,
        vertical: AppDimens.x4s,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (leading != null) ...{
                leading!,
              } else ...{
                const SizedBox(width: AppDimens.xs),
              },
              Expanded(
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.titleMedium,
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          const SizedBox(height: AppDimens.x5s),
          if (isExpanded) ...{Expanded(child: child)} else ...{child},
        ],
      ),
    );
  }
}
