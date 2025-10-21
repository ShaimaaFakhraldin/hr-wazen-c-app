import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/core/core.dart';

class DateDetailsRowWidget extends StatelessWidget {
  const DateDetailsRowWidget({
    required this.monthData,
    required this.onTap,
    super.key,
  });
  final String? monthData;
  final GestureTapCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          monthData!,
          style: context.labelMedium?.copyWith(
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
                style: context.labelMedium?.copyWith(
                  color: context.primary,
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
