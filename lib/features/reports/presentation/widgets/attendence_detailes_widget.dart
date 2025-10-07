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
import 'package:hr_wazen/shared/widgets/loading_list_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AttendanceDetailsScreen extends StatelessWidget {
  const AttendanceDetailsScreen({required this.data, super.key});
  final List<ReportsDataDataEntity> data;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocProvider(
        create: (_) => getIt<AttendenceReportDetailsCubit>(),
  child: Scaffold(
      backgroundColor: context.surface,
      body:  SizedBox(
          height: context.screenHeight * .53,
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: AppDimens.spaceSmall10),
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
                          '${RoutePaths.reportDetails}?month=${Uri.encodeComponent(monthData.yearMonth!)}',
                        );
                      } else {
                        debugPrint('️ monthData.yearMonth is null, cannot navigate');
                      }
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
                      borderRadius: BorderRadius.circular(AppDimens.fontSize16),
                    ),
                    child: Column(
                      children: [
                        ProgressbarWidget(
                          loading: false,
                          label: l10n.delay,
                          img: Assets.svg.icLate.path,
                          value: '${monthData.delayHours} Hours',
                          // img: Assets.images.progressIcon.path,
                          totalSteps: 100,
                          currentStep: monthData.delayHours!,
                        ),
                        const SizedBox(height: AppDimens.fontSize16),
                        ProgressbarWidget(
                          loading: false,

                          label: l10n.absenceTitle,
                          img: Assets.svg.icAbsent.path,
                          value: '${monthData.absenceDays} Days',
                         // img: Assets.images.criticalDuotone.path,
                          totalSteps: monthData.days!,
                          currentStep: monthData.absenceDays!,
                        ),
                        const SizedBox(height: AppDimens.fontSize16),
                        ProgressbarWidget(
                          loading: false,

                          label: l10n.attendance,
                          value: '${monthData.attendAndDeparture} Days',
                         img: Assets.svg.icCheck.path,
                         //img: Assets.images.check.path,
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
      ),
    ),
);
  }
}
