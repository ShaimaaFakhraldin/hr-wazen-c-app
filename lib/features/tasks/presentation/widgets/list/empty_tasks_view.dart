import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';

class EmptyTasksView extends StatelessWidget {
  const EmptyTasksView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.all(AppDimens.cXS),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.grayBackground,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Icon(
                Icons.task_alt,
                size: 40,
                color: AppColors.textDarkGray.withValues(alpha: 0.4),
              ),
            ),
            const SizedBox(height: AppDimens.f4XL),
            Text(
              context.l10n.noTasksForDate,
              style: context.labelMedium?.copyWith(
                fontSize: AppDimens.f2XL,
                fontWeight: FontWeight.w600,
                color: context.labelMedium?.color?.withValues(alpha: 0.3),
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
