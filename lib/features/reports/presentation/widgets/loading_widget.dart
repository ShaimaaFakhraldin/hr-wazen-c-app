import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/reports/data/models/reports_data_model.dart';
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
    return Skeletonizer(
          enabled: loading,
          child:type==l10n.files?
             Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppDimens.f2XL),
            Text(
              context.l10n.files,
              style:const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppDimens.f2XL),
            SizedBox(
              width: context.screenWidth,
              height: context.screenHeight * .4,
              child: ListView.separated(
                physics: const BouncingScrollPhysics(),
                separatorBuilder: (context, index) =>
                const SizedBox(height: AppDimens.fXS),
                itemCount: 3,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {},
                    child: MainCardWidget(
                      child: Column(
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(
                                width: 48,
                                height: 48,
                                child: Stack(
                                  children: [
                                    Positioned.fill(
                                        child:Container(decoration: ShapeDecoration(
                                          color:Colors.grey.shade300 ,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                        ),width: AppDimens.x2s, height: AppDimens.x2s)
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 5),
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'llllll',
                                      style: TextStyle(
                                        color: Color(0xFF333333),
                                        fontSize: 14,
                                        fontFamily: 'Bahij TheSansArabic',
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Text(
                                      'llllllllllllklklkllkkl',
                                      style: TextStyle(
                                        color: Color(0xFF656565),
                                        fontSize: 12,
                                        fontFamily: 'Bahij TheSansArabic',
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Container(
                            alignment: AlignmentDirectional.centerEnd,
                            child:  const Text(
                              '000',
                              style: TextStyle(
                                color: Color(0xFF4F4F4F),
                                fontSize: 12,
                                fontFamily: 'Bahij TheSansArabic',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        )
            :ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: AppDimens.fXS),
        itemCount: 3,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimens.x5s,
              vertical: AppDimens.x5s,
            ),
            child:Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DateDetailsRowWidget(
                    monthData: 'monthData',
                    onTap: () {},
                  ),
                const SizedBox(height: AppDimens.fM),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimens.fM,
                    vertical: AppDimens.fXS,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppDimens.fXL),
                  ),
                  child:type==l10n.attendance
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
                            const SizedBox(height: AppDimens.fXL),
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
                            const SizedBox(height: AppDimens.fXL),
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
                            const SizedBox(height: AppDimens.fXL),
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
                            const SizedBox(height: AppDimens.fXL),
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

