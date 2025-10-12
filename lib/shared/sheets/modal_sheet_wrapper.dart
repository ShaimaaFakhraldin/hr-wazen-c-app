import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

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
    this.icon,
    this.leading,
    this.isExpanded = false,
    this.hasCloseButton = true,
    this.height,
    this.backgroundColor,
    super.key,
  });

  /// The title of the modal sheet.
  final String title;

  /// The icon of the modal sheet displayed on top
  final Widget? icon;

  /// The content of the modal sheet
  final Widget child;

  /// The leading widget of the modal sheet
  /// This is optional and can be used to display an icon or any other widget.
  final Widget? leading;

  /// If the modal sheet is expanded or not.
  final bool isExpanded;

  /// The height of the modal sheet.
  final double? height;

  /// If the modal sheet has a close button or not.
  final bool hasCloseButton;

  /// The background color of the modal sheet.
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: context.screenWidth,
      padding: EdgeInsets.symmetric(
        horizontal: AppDimens.x7s,
        vertical: hasCloseButton ? 0 : AppDimens.f2XL,
      ),
      decoration: BoxDecoration(
        color: backgroundColor ?? context.surface,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(
            AppDimens.x7s,
          ),
          topRight: Radius.circular(
            AppDimens.x7s,
          ),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (leading != null) ...{
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: leading,
                ),
              },
              if (hasCloseButton) ...{
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: InkWell(
                    onTap: () => Navigator.pop(context),
                    child: Assets.svg.icClose.svg(),
                  ),
                ),
              },
            ],
          ),
          if (icon != null) ...[
            Center(child: icon),
            const SizedBox(height: AppDimens.x7s),
          ],
          Text(
            title,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppDimens.x7s),
          if (isExpanded) ...{Expanded(child: child)} else ...{child},
        ],
      ),
    );
  }
}
