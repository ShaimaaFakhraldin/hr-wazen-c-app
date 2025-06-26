import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class StatusChip extends StatelessWidget {
  const StatusChip({
    required this.status,
    required this.backgroundColor,
    required this.textColor,
    this.borderRadius,
    super.key,
  });

  final String status;
  final Color backgroundColor;
  final BorderRadiusGeometry? borderRadius;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Skeleton.replace(
      replacement: Container(
        height: 25,
        width: 100,
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimens.x4s,
          vertical: AppDimens.x5s - 2,
        ),
        decoration: BoxDecoration(
          color: context.shimmerColor,
          borderRadius: borderRadius ?? BorderRadius.circular(AppDimens.x3s),
        ),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimens.x4s,
          vertical: AppDimens.x5s - 2,
        ),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: borderRadius ?? BorderRadius.circular(AppDimens.x3s),
        ),
        child: Text(
          status,
          style: context.bodyMedium?.copyWith(
            color: textColor,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}
