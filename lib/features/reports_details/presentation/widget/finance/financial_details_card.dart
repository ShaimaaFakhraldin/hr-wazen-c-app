
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/features/language/presentation/cubit/language_cubit.dart';
import 'package:hr_wazen/features/reports_details/data/model/financial_details.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/financial_report_details_cubit.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:intl/intl.dart';

class FinanceCard extends StatelessWidget {
  const FinanceCard({required this.data, super.key});
  final FinancialDetailsData? data;

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<FinancialReportDetailsCubit>();

    final selectedDate = cubit.selectedDate;
    final currentLanguage = context.read<LanguageCubit>().appLanguage;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Column(
        children: [
          SizedBox(height: 20,),
          Center(
            child: Text(
              DateFormat('MM yyyy ', currentLanguage.toString())
                  .format(selectedDate),
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: Colors.black,
                fontSize: AppDimens.fontM,
              ),
            ),
          ),
          SizedBox(height: 10,),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimens.x7s,
              vertical: AppDimens.spaceSmall10,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppDimens.fontSize16),
              border: Border.all(
                color:AppColors.containerShadow.withOpacity(0.1),
                width: 2,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.imgContainerColor,
                    borderRadius: BorderRadius.circular(AppDimens.x5s),
                  ),
                  child:
                  Assets.images.moneyGreen.image(
                      width: AppDimens.xs,
                      height: AppDimens.xs),
                ),
                const SizedBox(width: AppDimens.spaceSmall10,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('صافي مستحقات', style:
                    const TextStyle(fontSize: AppDimens.fontSize12,
                        color: Colors.black,fontWeight: FontWeight.w400)),
                    const SizedBox(height: AppDimens.radiusS),
                    Text('${data?.netSalary ?? ''}', style:
                    const TextStyle(fontSize: AppDimens.fontSize12,
                        color: Colors.grey)),
                  ],
                ),
                // const Spacer(),
              ],
            ),
          ),
          const SizedBox(height: AppDimens.spaceSmall10,),
          Container(
            padding: const EdgeInsets.symmetric
              (horizontal: AppDimens.x7s,vertical: AppDimens.spaceSmall10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppDimens.fontSize16),
              border: Border.all(
                color:AppColors.containerShadow.withOpacity(0.1),
                width: 2,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.imgContainerColor,
                    borderRadius: BorderRadius.circular(AppDimens.x5s),
                  ),
                  child:
                  Assets.images.redMoney.image(
                      width: AppDimens.xs,
                      height: AppDimens.xs),
                ),
                const SizedBox(width: AppDimens.spaceSmall10,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('خصم تأمينات', style:
                    const TextStyle(fontSize: AppDimens.fontSize12,
                        color: Colors.black,fontWeight: FontWeight.w400)),
                    const SizedBox(height: AppDimens.radiusS),
                    Text('${data?.insuranceDeduct ?? ''}', style:
                    const TextStyle(fontSize: AppDimens.fontSize12,
                        color: Colors.grey)),
                  ],
                ),
                // const Spacer(),
              ],
            ),
          ),
          const SizedBox(height: AppDimens.spaceSmall10,),
          Container(
            padding: const EdgeInsets.symmetric
              (horizontal: AppDimens.x7s,vertical: AppDimens.spaceSmall10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppDimens.fontSize16),
              border: Border.all(
                color:AppColors.containerShadow.withOpacity(0.1),
                width: 2,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.imgContainerColor,
                    borderRadius: BorderRadius.circular(AppDimens.x5s),

                  ),
                  child:
                  Assets.images.moneyGreen.image(
                      width: AppDimens.xs,
                      height: AppDimens.xs),
                ),
                const SizedBox(width: AppDimens.spaceSmall10,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('خصم ضرائب ', style:
                    const TextStyle(fontSize: AppDimens.fontSize12,
                        color: Colors.black,fontWeight: FontWeight.w400)),
                    //const SizedBox(height: AppDimens.radiusS),
                    Text('- ${data?.loanDeduct ?? ''}', style:
                    const TextStyle(fontSize: AppDimens.fontSize12,
                        color: Colors.grey)),
                  ],
                ),
                // const Spacer(),
              ],
            ),
          ),
          const SizedBox(height: AppDimens.spaceSmall10,),
          Container(
            padding: const EdgeInsets.symmetric
              (horizontal: AppDimens.x7s,vertical: AppDimens.spaceSmall10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppDimens.fontSize16),
              border: Border.all(
                color:AppColors.containerShadow.withOpacity(0.1),
                width: 2,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.imgContainerColor,
                    borderRadius: BorderRadius.circular(AppDimens.x5s),
                  ),
                  child:
                  Assets.images.moneyGreen.image(
                      width: AppDimens.xs,
                      height: AppDimens.xs),
                ),
                const SizedBox(width: AppDimens.spaceSmall10,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('إجمالي مستحقات', style:
                    const TextStyle(fontSize: AppDimens.fontSize12,
                        color: Colors.black,fontWeight: FontWeight.w400)),
                    //const SizedBox(height: AppDimens.radiusS),
                    Text('${data?.basicSalary ?? ''}', style:
                    const TextStyle(fontSize: AppDimens.fontSize12,
                        color: Colors.grey)),
                  ],
                ),
                // const Spacer(),
              ],
            ),
          ),
        ],
      ),
    );
  }

}