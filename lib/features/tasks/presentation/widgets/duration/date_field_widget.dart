import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_description_widget.dart';

class DateFieldWidget extends StatelessWidget {
  const DateFieldWidget({
    required this.label,
    required this.value,
    required this.onTap,
    super.key,
  });

  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.info_outline,
                // color: AppColors.secondaryText,
                size: 16,
              ),
              const SizedBox(width: 4),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  // color: AppColors.secondaryText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          MainDescriptionWidget(
            child: Row(
              children: [
                Assets.svg.icIconCalender.svg(height: 20, width: 20),
                const SizedBox(width: 8),
                Text(
                  value,
                  style: context.labelSmall!.copyWith(
                    // color: Color(0xFF666666),
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    height: 1.60,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
