import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';




class EmptyFinanceReportView extends StatelessWidget {
  const EmptyFinanceReportView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.all(AppDimens.paddingXXXL),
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
                Icons.do_not_disturb_alt,
                size: 40,
                color: AppColors.textDarkGray.withValues(alpha: 0.4),
              ),
            ),
            const SizedBox(height: AppDimens.spaceXXXL),
            Text(
              'لا يوجد تقرير مالى',
              style: TextStyle(
                fontSize: AppDimens.fontXL,
                fontWeight: FontWeight.w600,
                color: AppColors.textDarkGray.withValues(alpha: 0.7),
                height: 1.4,
              ),
            ),
            const SizedBox(height: AppDimens.spaceM),
          ],
        ),
      ),
    );
  }
}