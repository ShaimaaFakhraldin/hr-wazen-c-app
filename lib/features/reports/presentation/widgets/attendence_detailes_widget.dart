import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/config/constants/route_paths.dart';
import 'package:hr_wazen/config/routes/app_router.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/reports/data/models/reports_data_model.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/date_details_row_widget.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/progress_bar_widget.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/attendance_report_details_cubit.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:hr_wazen/shared/widgets/loading_list_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AttendanceDetailsScreen extends StatelessWidget {
  const AttendanceDetailsScreen({required this.data, super.key});
  final List<ReportsDataDataEntity> data;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final color =
        context.isDarkMode ? const Color(0xff0D0D0D) : AppColors.textFieldColor;
    return BlocProvider(
        create: (_) => getIt<AttendenceReportDetailsCubit>(),
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: data.length,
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
                  monthData: monthData.yearMonth,
                  onTap: () {
                    if (monthData.yearMonth != null) {
                      context.router.pushPath(
                        '${RoutePaths.reportDetails}?month=${Uri
                            .encodeComponent(monthData.yearMonth!)}',
                      );
                    } else {
                      debugPrint(
                          '️ monthData.yearMonth is null, cannot navigate');
                    }
                  },
                ),
                const SizedBox(height: AppDimens.fM),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimens.fM,
                    vertical: AppDimens.fXS,
                  ),
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(AppDimens.fXL),
                  ),
                  child: Column(
                    children: [
                      ProgressbarWidget(
                        loading: false,
                        label: l10n.delay,
                        img: Assets.svg.icLate.path,
                        value: '${monthData.delayHours} ${l10n.hours}',
                        totalSteps: 100,
                        currentStep: monthData.delayHours!,
                      ),
                      const SizedBox(height: AppDimens.fXL),
                      ProgressbarWidget(
                        loading: false,

                        label: l10n.absenceTitle,
                        img: Assets.svg.icAbsent.path,
                        value: '${monthData.absenceDays} ${l10n.days}',
                        totalSteps: monthData.days!,
                        currentStep: monthData.absenceDays!,
                      ),
                      const SizedBox(height: AppDimens.fXL),
                      ProgressbarWidget(
                        loading: false,

                        label: l10n.attendance,
                        value: '${monthData.attendAndDeparture} ${l10n.days}',
                        img: Assets.svg.icCheck.path,
                        totalSteps: monthData.days!,
                        currentStep: monthData.attendAndDeparture!,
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
