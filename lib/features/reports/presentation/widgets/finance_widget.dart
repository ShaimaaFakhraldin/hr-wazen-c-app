import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/config/constants/route_paths.dart';
import 'package:hr_wazen/config/routes/app_router.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/reports/reports.dart';
import 'package:hr_wazen/features/reports/data/models/reports_data_model.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/date_details_row_widget.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/financial_report_details_cubit.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FinanceWidget extends StatelessWidget {
  const FinanceWidget({required this.data, super.key});

  final List<ReportsDataDataEntity> data;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<FinancialReportDetailsCubit>(),
      child: ListView.builder(
        shrinkWrap: true,
        padding: const EdgeInsets.symmetric(vertical: AppDimens.fXS),
        itemCount: data.length,
        itemBuilder: (context, index) {
          final monthData = data[index];
          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimens.fXS,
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
                        '${RoutePaths.reportfinanceDetails}?month=${Uri.encodeComponent(monthData.yearMonth!)}',
                      );
                    } else {
                      debugPrint(
                        '️ monthData.yearMonth is null, cannot navigate',
                      );
                    }
                  },
                ),
                const SizedBox(height: AppDimens.fM),
                Column(
                  children: [
                    //   for (final item in monthData)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppDimens.x5s),
                      child: _FinanceCard(data: monthData),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _FinanceCard extends StatelessWidget {
  const _FinanceCard({required this.data});

  final ReportsDataDataEntity data;

  @override
  Widget build(BuildContext context) {
    final color =
    context.isDarkMode ? const Color(0xff0D0D0D) : AppColors.textFieldColor;

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimens.fXS,
            vertical: AppDimens.fXS,
          ),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(AppDimens.fXL),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: context.primary.withValues(alpha: 0.180),
                  borderRadius: BorderRadius.circular(AppDimens.x5s),
                ),
                child: Assets.images.moneyGreen.image(
                  width: AppDimens.xs,
                  height: AppDimens.xs,
                ),
              ),
              const SizedBox(
                width: AppDimens.fXS,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        context.l10n.netSalary,
                        style: const TextStyle(
                          fontSize: AppDimens.fM,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(width: AppDimens.rS),
                      Text(
                        '" ${data.netSalary} " ${context.l10n.sr}',
                        style: context.labelMedium?.copyWith(
                          fontSize: AppDimens.fM,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppDimens.rS),
                  Text(
                    'Salary/${data.yearMonth}',
                    style: context.labelMedium?.copyWith(
                      fontSize: AppDimens.fM,
                      color: context.labelMedium?.color?.withValues(
                        alpha: 0.70,
                      ),
                    ),
                  ),
                ],
              ),
              // const Spacer(),
            ],
          ),
        ),
      ],
    );
  }
}
