import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/config/routes/app_router.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/reports/data/models/reports_model.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/date_details_row_widget.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/progress_bar_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class OverTimeWidget extends StatelessWidget {
  const OverTimeWidget({required this.data, super.key});
  final List<MonthAttendanceData> data;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: AppDimens.spaceSmall10),
        itemCount: 1,
        itemBuilder: (context, index) {
          final monthData = data[index];
          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimens.x5s,
              vertical: AppDimens.x5s,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DateDetailsRowWidget(
                  monthData: 'monthData',
                  onTap: () {
                    context.router.push(const AttendanceReportDetailsRoute());
                  },
                ),
                const SizedBox(height: AppDimens.fontSize12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimens.fontSize12,
                    vertical: AppDimens.spaceSmall10,
                  ),

                  decoration: BoxDecoration(
                    color: AppColors.containerColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      ProgressbarWidget(
                        loading: false,
                        label: l10n.overTimeRate,
                        value: '70%',
                        img: Assets.svg.icFlage.path,
                        totalSteps: monthData.delayTotal,
                        currentStep: monthData.delayCurrent,
                        progressGradient: const LinearGradient(
                          colors: [
                            Color(0xFFFF2E00),
                            Color(0xFFFF4080),
                            Color(0xFFF3AF3D),
                            Color(0xFF8ACD41),
                            Color(0xFF32D172),
                            Color(0xFF6BD5BF),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppDimens.fontSize16),
                      ProgressbarWidget(
                        loading: false,
                        label: l10n.netOverTime,
                        value: monthData.absenceValue,
                        img: Assets.svg.icFlage.path,
                        totalSteps: monthData.absenceTotal,
                        currentStep: monthData.absenceCurrent,
                      ),
                      const SizedBox(height: AppDimens.fontSize16),
                      ProgressbarWidget(
                        loading: false,
                        label: l10n.totalOverTime,
                        value: monthData.attendanceValue,
                        img: Assets.svg.icFlage.path,
                        totalSteps: monthData.absenceTotal,
                        currentStep: monthData.absenceCurrent,
                        progressGradient: const LinearGradient(
                          colors: [Color(0xFF2FEA9B), Color(0xFF7FDD53)],
                        ),
                        backgroundColor: const Color(0xFFE8F5E9),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
