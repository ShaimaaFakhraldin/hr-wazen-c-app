import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/reports/data/models/reports_data_model.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/date_details_row_widget.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/progress_bar_widget.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/holiday_report_details_cubit.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class HolidaysWidget extends StatelessWidget {
  const HolidaysWidget({required this.data, super.key});
  final List<ReportsDataDataEntity> data;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocProvider(
      create: (_) => getIt<HolidayReportDetailsCubit>(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SizedBox(
          height: context.screenHeight * .53,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(
              vertical: AppDimens.spaceSmall10,
            ),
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
                    // HolidaysReportDetailsScreen
                    DateDetailsRowWidget(
                      monthData: monthData.yearMonth,
                      onTap: () {
                        // context.router.push(
                        //   HolidaysDetailsRoute(month: monthData.yearMonth),
                        // );

                        if (monthData.yearMonth != null) {
                          context.router.pushPath(
                            '${RoutePaths.reportHolidayDetails}?month=${Uri.encodeComponent(monthData.yearMonth!)}',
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
                        borderRadius: BorderRadius.circular(
                          AppDimens.fontSize16,
                        ),
                      ),
                      child: Column(
                        children: [
                          ProgressbarWidget(
                            loading: false,
                            label: l10n.holidays,
                            value:
                                '${monthData.vacationsDaysCount}/${monthData.leaveBalance}',
                            // img:Assets.images.drinkLight.path,
                            totalSteps: monthData.leaveBalance!,
                            currentStep: monthData.vacationsDaysCount!,
                            img: Assets.svg.icDrinkLight.path,
                            progressGradient: const LinearGradient(
                              colors: [Color(0xFF7FDD53), Color(0xFFFFBF1A)],
                            ),
                            // backgroundColor: const Color(0xFFE8F5E9),
                          ),
                          const SizedBox(height: AppDimens.fontSize16),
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
