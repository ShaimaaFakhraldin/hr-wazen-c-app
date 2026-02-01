import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/core/core.dart';

class SingleContainerDate extends StatelessWidget {
  SingleContainerDate({
    required this.label,
    required this.onPressed,
    this.isSelected = false,
    super.key,
  });

  final String label;
  bool isSelected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15),
        // width: context.screenWidth * 0.28,
        decoration: BoxDecoration(
          color: context.adaptiveBackground,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              color: isSelected ? context.primary : AppColors.grayBackground),
        ),
        child: Center(
          child: Text(
            label,
            style: context.labelMedium?.copyWith(),
          ),
        ),
      ),
    );
  }
}
