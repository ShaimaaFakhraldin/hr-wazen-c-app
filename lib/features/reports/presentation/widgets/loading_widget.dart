import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/reports/data/models/reports_data_entity.dart';
import 'package:hr_wazen/features/reports/data/models/reports_model.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/date_details_row_widget.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/progress_bar_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:skeletonizer/skeletonizer.dart';

class LoadingReportWidget extends StatelessWidget {
  const LoadingReportWidget({
    required this.data,
    required this.type, this.loading = false,
    super.key,
  });

  final List<ReportsDataDataEntity> data;
  final bool loading;
  final String type;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: AppDimens.spaceSmall10),
      itemCount: 3,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimens.x5s,
            vertical: AppDimens.x5s,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Placeholder date
              Skeletonizer(
                enabled: loading,
                child: DateDetailsRowWidget(
                  monthData: 'monthData',
                  onTap: () {},
                ),
              ),
              const SizedBox(height: AppDimens.fontSize12),
              // Placeholder card
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimens.fontSize12,
                  vertical: AppDimens.spaceSmall10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppDimens.fontSize16),
                ),
                child:type==l10n.attendance ||type==l10n.finance
                    ? Column(
                  children: [
                    ProgressbarWidget(
                      loading: loading,
                      label: context.l10n.holidays,
                      value: '0/10',
                      totalSteps: 10,
                      currentStep: 0,
                      img: Assets.svg.icDrinkLight.path,
                      progressGradient: LinearGradient(
                        colors: [
                          Colors.grey.shade300,
                          Colors.grey.shade100,
                        ],
                      ),
                    ),
                    const SizedBox(height: AppDimens.fontSize16),
                    ProgressbarWidget(
                      loading: loading,
                      label: context.l10n.holidays,
                      value: '0/10',
                      totalSteps: 10,
                      currentStep: 0,
                      img: Assets.svg.icDrinkLight.path,
                      progressGradient: LinearGradient(
                        colors: [
                          Colors.grey.shade300,
                          Colors.grey.shade100,
                        ],
                      ),
                    ),
                    const SizedBox(height: AppDimens.fontSize16),
                    ProgressbarWidget(
                      loading: loading,
                      label: context.l10n.holidays,
                      value: '0/10',
                      totalSteps: 10,
                      currentStep: 0,
                      img: Assets.svg.icDrinkLight.path,
                      progressGradient: LinearGradient(
                        colors: [
                          Colors.grey.shade300,
                          Colors.grey.shade100,
                        ],
                      ),
                    ),
                    const SizedBox(height: AppDimens.fontSize16),
                  ],
                )
                    :Column(
                  children: [
                    ProgressbarWidget(
                      loading: loading,
                      label: context.l10n.holidays,
                      value: '0/10',
                      totalSteps: 10,
                      currentStep: 0,
                      img: Assets.svg.icDrinkLight.path,
                      progressGradient: LinearGradient(
                        colors: [
                          Colors.grey.shade300,
                          Colors.grey.shade100,
                        ],
                      ),
                    ),
                    const SizedBox(height: AppDimens.fontSize16),
                  ],
                ),
              ),

            ],
          ),
        );
      },
    );
  }
}


