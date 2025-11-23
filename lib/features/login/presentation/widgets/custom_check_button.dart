import 'package:flutter/material.dart';

class CustomCheckButton extends StatelessWidget {
  const CustomCheckButton({
    required this.isChecked,
    required this.onTap,
    super.key,
    this.size = 22,
    this.borderColor,
    this.checkedColor,
    this.iconColor,
  });

  final bool isChecked;
  final VoidCallback onTap;
  final double size;
  final Color? borderColor;
  final Color? checkedColor;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: isChecked
              ? (checkedColor ?? theme.colorScheme.primary)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color:
                borderColor ??
                (isChecked
                    ? (checkedColor ?? theme.colorScheme.primary)
                    : theme.dividerColor),
            width: 1.8,
          ),
        ),
        child: isChecked
            ? Icon(
                Icons.check,
                color: iconColor ?? Colors.white,
                size: size * 0.7,
              )
            : null,
      ),
    );
  }
}
