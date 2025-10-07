import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/reports_details/data/model/over_time_details.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:skeletonizer/skeletonizer.dart';

class OverTimeDetailsCard extends StatelessWidget {
  const OverTimeDetailsCard({
    required this.detailsModel,
    this.loading = false,
    super.key,
  });

  final OverTimeDetailsDataOvertimes detailsModel;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    if (loading) {
      // Skeleton layout mimicking the card structure
      return MainCardWidget(
        child: Row(
          children: [
            // Flag icon placeholder
            Container(
              padding: const EdgeInsets.all(10),
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(AppDimens.x5s),
              ),
            ),
            const SizedBox(width: AppDimens.spaceSmall10),
            // Text placeholders
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 100,
                  height: 12,

                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(AppDimens.x3s),
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  width: 80,
                  height: 12,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(AppDimens.x3s),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    }

    // Normal card when not loading
    return MainCardWidget(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppColors.imgContainerColor,
              borderRadius: BorderRadius.circular(AppDimens.x5s),
            ),
            child: Assets.svg.endWork.svg(
              width: AppDimens.xs,
              height: AppDimens.xs,
            ),
          ),
          const SizedBox(width: AppDimens.spaceSmall10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.overTime,
                style:  TextStyle(
                  color: Colors.black,
                  fontSize: 12,
                  fontFamily: '29LT Bukra',
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0.02,
                ),
              ),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: detailsModel.start ?? '',
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        fontFamily: '29LT Bukra',
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.02,
                      ),
                    ),
                    const TextSpan(
                      text: '  :  ',
                      style: TextStyle(
                        color: Color(0xFF8A8A8A),
                        fontSize: 12,
                        fontFamily: '29LT Bukra',
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0.02,
                      ),
                    ),
                    TextSpan(
                      text: detailsModel.end ?? '',
                      style: const TextStyle(
                        color: Color(0xFF8A8A8A),
                        fontSize: 12,
                        fontFamily: '29LT Bukra',
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.02,
                      ),
                    ),
                  ],
                ),
                textAlign: TextAlign.right,
              ),
            ],
          ),
        ],
      ),
    );
  }
}