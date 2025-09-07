import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/reports/data/models/reports_model.dart';

class DateDetailsRowWidget extends StatelessWidget {
  const DateDetailsRowWidget({
    required this.monthData,
    required this.onTap,
    super.key,
  });
  final MonthAttendanceData monthData;

  final GestureTapCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          monthData.month,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          // '2025',
          monthData.year,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Spacer(),
        InkWell(
          onTap: onTap,
          child: Row(
            children: [
              Text(
                context.l10n.details,
                style: const TextStyle(
                  color: AppColors.lightPrimary,
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
