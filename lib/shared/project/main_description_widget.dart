import 'package:flutter/material.dart';

class MainDescriptionWidget extends StatelessWidget {
  const MainDescriptionWidget({
    super.key,
    this.containerPadding,
    this.backgroundColor,
    this.child,
  });

  final EdgeInsets? containerPadding;
  final Color? backgroundColor;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding:
          containerPadding ??
          const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color:
            backgroundColor ??
            Theme.of(context).colorScheme.primary.withValues(alpha: 0.19),
        borderRadius: BorderRadius.circular(8),
      ),
      child: child,
    );
  }
}
