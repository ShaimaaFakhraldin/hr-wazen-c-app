import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';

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
            end: Alignment.bottomCenter,
            colors: isSelected
                ? [
                    const Color(0xFF00B5A6).withValues(alpha: 0),
                    const Color(0xFF00B5A6),
                  ]
                : [
                    AppColors.lightPrimary,
                    AppColors.lightPrimary.withValues(alpha: 0.9),
                  ],
          ),
          borderRadius: BorderRadius.circular(AppDimens.fontSize12),
          border: Border.all(color: AppColors.white.withAlpha(35)),
        ),
        child: Center(
          child: Text(
            title,
            style: const TextStyle(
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
