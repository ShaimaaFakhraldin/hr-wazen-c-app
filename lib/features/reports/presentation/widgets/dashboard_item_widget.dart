import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';

class DashboardItem extends StatelessWidget {
  const DashboardItem({
    required this.title,
    this.isSelected = false,
    this.onTap,
    super.key,
  });

  final String title;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isSelected
                ? [
                    context.adaptiveReportContainerColor.withValues(alpha: 0.05),
                    context.adaptiveReportContainerColor,
                  ]
                : [
                    context.primary.withValues(alpha: .05),
                    context.primary,
                  ],
          ),
          borderRadius: BorderRadius.circular(AppDimens.fM),
          border: Border.all(color: AppColors.white.withAlpha(35)),
        ),
        child: Center(
          child: Text(
            title,
            style: context.labelMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
