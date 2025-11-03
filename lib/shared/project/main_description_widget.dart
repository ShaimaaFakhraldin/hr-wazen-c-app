import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';

class MainDescriptionWidget extends StatelessWidget {
  const MainDescriptionWidget({
    super.key,
    this.containerPadding,
    this.backgroundColor,
    this.child, this.borderColor,
  });

  final EdgeInsets? containerPadding;
  final Color? backgroundColor;
  final Widget? child;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding:
          containerPadding ??
          const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(
          color:borderColor?? context.theme.inputDecorationTheme.border!.borderSide.color,
        ),
        color:
            backgroundColor ??
            Theme.of(context).colorScheme.surface.withValues(alpha: 0.19),
        borderRadius: BorderRadius.circular(8),
      ),
      child: child,
    );
  }
}
