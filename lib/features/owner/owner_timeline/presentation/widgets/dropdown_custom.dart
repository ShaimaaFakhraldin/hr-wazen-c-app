import 'package:flutter/material.dart';

class CustomDropdown<T> extends StatelessWidget {
  const CustomDropdown({
    required this.options,
    required this.selectedValue,
    required this.onChanged,
    this.height,
    this.width,
    this.borderRadius = 12.0,
    this.borderColor,
    this.backgroundColor = Colors.white,
    this.fontSize = 14,
    this.iconColor,
    super.key,
  });

  final List<T> options;
  final T selectedValue;
  final ValueChanged<T?> onChanged;
  final double? height;
  final double? width;
  final double borderRadius;
  final Color? borderColor;
  final Color backgroundColor;
  final double fontSize;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      height: height ?? 50,
      width: width ?? 150,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          color: borderColor ?? theme.disabledColor .withValues(alpha: 0.07),
          width: 1.5,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
         isExpanded: true,
          value: selectedValue,
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: iconColor ?? theme.disabledColor,
            size: 24,
          ),
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
          items: options.map((value) {
            return DropdownMenuItem<T>(
              value: value,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  '" ${value.toString()} "',
                  style: TextStyle(fontSize: fontSize,color: theme.hintColor),
                ),
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
