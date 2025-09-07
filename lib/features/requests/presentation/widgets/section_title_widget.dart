import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';

class SectionTitleWidget extends StatelessWidget {
  const SectionTitleWidget({
    required this.title,
    required this.action,
    super.key,
  });
  final String title;
  final String action;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          action,
          style: const TextStyle(
            color: AppColors.lightPrimary,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
