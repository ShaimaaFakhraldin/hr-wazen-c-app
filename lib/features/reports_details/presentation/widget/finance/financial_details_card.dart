import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/language/presentation/cubit/language_cubit.dart';
import 'package:hr_wazen/features/reports_details/data/model/financial_details.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/financial_report_details_cubit.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/financial_report_details_state.dart';
import 'package:hr_wazen/features/reports_details/presentation/widget/attendance/empty_report_view.dart';
import 'package:hr_wazen/features/reports_details/presentation/widget/finance/empty_finance_report_view.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';

class FinanceCard extends StatelessWidget {
  const FinanceCard({required this.data, super.key});

  final FinancialDetailsData? data;

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<FinancialReportDetailsCubit>();

    final selectedDate = cubit.selectedDate;
    final currentLanguage = context.read<LanguageCubit>().appLanguage;
    return BlocBuilder<
      FinancialReportDetailsCubit,
      FinancialReportDetailsState
    >(
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          loading: () => true,
          orElse: () => false,
        );
        if (isLoading) {
          // Skeleton layout mimicking the card structure
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Skeletonizer(
              enabled: isLoading,
              effect: ShimmerEffect(
                baseColor: Colors.grey.shade300,
                highlightColor: Colors.grey.shade100,
              ),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  // Skeleton for month title
                  Container(
                    width: 120,
                    height: 10,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  const SizedBox(height: 30),
                  // Skeleton for each finance row
                  ...List.generate(
                    1,
                    (_) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: MainCardWidget(
                        child: Row(
                          children: [
                            // Icon placeholder
                            Container(
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                            const SizedBox(width: 10),
                            // Text placeholders
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 120,
                                  height: 12,
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade300,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Container(
                                  width: 80,
                                  height: 12,
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade300,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        if (data == null) {
          return const EmptyReportView();
        } else {
          return Skeletonizer(
            enabled: isLoading,
            effect: ShimmerEffect(
              baseColor: Colors.grey.shade300,
              highlightColor: Colors.grey.shade100,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                children: [
                  SizedBox(
                    height: 20,
                  ),

                  Center(
                    child: Text(
                      DateFormat(
                        'MMMM yyyy ',
                        currentLanguage.toString(),
                      ).format(selectedDate),
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                        fontSize: AppDimens.fontM,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),

                  MainCardWidget(
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: AppColors.imgContainerColor,
                            borderRadius: BorderRadius.circular(AppDimens.x5s),
                          ),
                          child: Assets.images.moneyGreen.image(
                            width: AppDimens.xs,
                            height: AppDimens.xs,
                          ),
                        ),
                        const SizedBox(
                          width: AppDimens.spaceSmall10,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.l10n.netSalary,
                              style: const TextStyle(
                                fontSize: AppDimens.fontSize12,
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            const SizedBox(height: AppDimens.radiusS),
                            Text(
                              '${data?.netSalary ?? ''}',
                              style: const TextStyle(
                                fontSize: AppDimens.fontSize12,
                                color: Colors.black,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        // const Spacer(),
                      ],
                    ),
                  ),

                  const SizedBox(
                    height: AppDimens.spaceSmall10,
                  ),

                  MainCardWidget(
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: AppColors.imgContainerColor,
                            borderRadius: BorderRadius.circular(AppDimens.x5s),
                          ),
                          child: Assets.images.redMoney.image(
                            width: AppDimens.xs,
                            height: AppDimens.xs,
                          ),
                        ),
                        const SizedBox(
                          width: AppDimens.spaceSmall10,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.l10n.insuranceDeduct,
                              style: const TextStyle(
                                fontSize: AppDimens.fontSize12,
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            const SizedBox(height: AppDimens.radiusS),
                            Text(
                              '${data?.insuranceDeduct ?? ''}',
                              style: const TextStyle(
                                fontSize: AppDimens.fontSize12,
                                color: Colors.black,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        // const Spacer(),
                      ],
                    ),
                  ),

                  const SizedBox(
                    height: AppDimens.spaceSmall10,
                  ),
                  MainCardWidget(
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: AppColors.imgContainerColor,
                            borderRadius: BorderRadius.circular(AppDimens.x5s),
                          ),
                          child: Assets.images.moneyGreen.image(
                            width: AppDimens.xs,
                            height: AppDimens.xs,
                          ),
                        ),
                        const SizedBox(
                          width: AppDimens.spaceSmall10,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.l10n.taxDeduct,
                              style: const TextStyle(
                                fontSize: AppDimens.fontSize12,
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            //const SizedBox(height: AppDimens.radiusS),
                            Text(
                              '- ${data?.loanDeduct ?? ''}',
                              style: const TextStyle(
                                fontSize: AppDimens.fontSize12,
                                color: Colors.black,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        // const Spacer(),
                      ],
                    ),
                  ),

                  const SizedBox(
                    height: AppDimens.spaceSmall10,
                  ),
                  MainCardWidget(
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: AppColors.imgContainerColor,
                            borderRadius: BorderRadius.circular(AppDimens.x5s),
                          ),
                          child: Assets.images.moneyGreen.image(
                            width: AppDimens.xs,
                            height: AppDimens.xs,
                          ),
                        ),
                        const SizedBox(
                          width: AppDimens.spaceSmall10,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.l10n.totalSalary,
                              style: const TextStyle(
                                fontSize: AppDimens.fontSize12,
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            //const SizedBox(height: AppDimens.radiusS),
                            Text(
                              '${data?.basicSalary ?? ''}',
                              style: const TextStyle(
                                fontSize: AppDimens.fontSize12,
                                color: Colors.black,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        // const Spacer(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }
      },
    );
  }
}
