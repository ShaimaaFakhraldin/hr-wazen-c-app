import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:flutter/material.dart';

class DetailsItem extends StatelessWidget {
  const DetailsItem({
    required this.title,
    required this.value,
    required this.icon,
    this.fontSize,
    super.key,
  });

  final String title;
  final String value;
  final IconData icon;
  final double? fontSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: context.secondary, size: 20),
        const SizedBox(width: AppDimens.x4s),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 1,
                style: context.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                value,
                maxLines: 5,
                overflow: TextOverflow.ellipsis,
                style: context.labelMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: ThemeColors.neutral700,
                  fontSize: fontSize,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppDimens.x4s),
      ],
    );
  }
}
