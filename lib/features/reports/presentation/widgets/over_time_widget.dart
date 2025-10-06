import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/config/constants/route_paths.dart';
import 'package:hr_wazen/config/routes/app_router.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/reports/reports.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/features/reports/data/models/reports_data_model.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/date_details_row_widget.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/progress_bar_widget.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/over_time_report_details_cubit.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class OverTimeWidget extends StatelessWidget {
  const OverTimeWidget({required this.data, super.key});
  final List<ReportsDataDataEntity> data;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocProvider(
      create: (_) => getIt<OverTimeReportDetailsCubit>(),
  child: Scaffold(
      backgroundColor: Colors.white,
      body:SizedBox(
        height: context.screenHeight * .53,
        child: ListView.builder(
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
                    monthData: monthData.yearMonth,
                    onTap: () {
                      if (monthData.yearMonth != null) {
                        context.router.pushPath(
                          '${RoutePaths.reportOverTimeDetails}?month=${Uri.encodeComponent(monthData.yearMonth!)}',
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
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        ProgressbarWidget(
                          loading: false,
                          label: l10n.totalOverTime,
                          value: '${monthData.overtimesHours}/${monthData.totalOvertime}',
                          img: Assets.svg.ring.path,
                          totalSteps: monthData.totalOvertime!.toInt(),
                          currentStep: monthData.overtimesHours!.toInt(),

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
