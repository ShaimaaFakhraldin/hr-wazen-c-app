import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/config/routes/app_router.dart';
import 'package:hr_wazen/features/reports/data/models/reports_model.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/date_details_row_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class FinanceWidget extends StatelessWidget {
  const FinanceWidget({required this.data, super.key});
  final List<MonthAttendanceData> data;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: AppDimens.spaceSmall10),
        itemCount: 1,
        itemBuilder: (context, index) {
          final monthData = data[index];
          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimens.spaceSmall10,
              vertical: AppDimens.x5s,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DateDetailsRowWidget(
                  monthData: monthData,
                  onTap: () {
                    context.router.push(const AttendanceReportDetailsRoute());
                  },
                ),
                const SizedBox(height: AppDimens.fontSize12),
                Column(
                  children: [
                    for (final item in monthData.items)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppDimens.x5s),
                        child: _FinanceCard(data: item),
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
  final AttendanceItem data;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimens.x7s,
            vertical: AppDimens.spaceSmall10,
          ),
          decoration: BoxDecoration(
            color: AppColors.containerColor,
            borderRadius: BorderRadius.circular(AppDimens.fontSize16),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.imgContainerColor,
                  borderRadius: BorderRadius.circular(AppDimens.x5s),
                ),
                child: Image.asset(
                  data.type == '1'
                      ? Assets.images.moneyGreen.path
                      : Assets.images.redMoney.path,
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
                    data.label,
                    style: const TextStyle(
                      fontSize: AppDimens.fontSize12,
                      color: Colors.black,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: AppDimens.radiusS),
                  Text(
                    data.value,
                    style: const TextStyle(
                      fontSize: AppDimens.fontSize12,
                      color: Colors.grey,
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
      ],
    );
  }
}
