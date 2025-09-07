import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:hr_wazen/shared/report_details/report_details_model.dart';

class HolidaysDetailsCard extends StatelessWidget {
  const HolidaysDetailsCard({
    required this.detailsModel,
    this.loading = false,
    super.key,
  });
  final ReportDetailsModel detailsModel;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return MainCardWidget(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppDimens.radiusL),
            decoration: ShapeDecoration(
              color: context.primary.withValues(alpha: 0.180),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Assets.svg.icDrinkLight.svg(
              width: AppDimens.xs,
              height: AppDimens.xs,
              colorFilter: loading
                  ? ColorFilter.mode(
                      context.shimmerColor,
                      BlendMode.srcIn,
                    )
                  : null,
            ),
          ),
          const SizedBox(width: AppDimens.spaceSmall10),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'إجازة رسمية',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 12,
                  fontFamily: '29LT Bukra',
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0.02,
                ),
              ),
              Text(
                'اليوم الوطني السعودي',
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 12,
                  fontFamily: '29LT Bukra',
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.02,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
