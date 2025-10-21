import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/reports_details/data/model/permission_details.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PermissionDetailsCard extends StatelessWidget {
  const PermissionDetailsCard({
    required this.detailsModel,
    this.loading = false,
    super.key,
  });

  final PermissionDetailsData detailsModel;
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
                color: AppColors.filesBoxShadowColor,
                borderRadius: BorderRadius.circular(AppDimens.x5s),
              ),
            ),
            const SizedBox(width: AppDimens.fXS),
            // Text placeholders
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 100,
                  height: 12,

                  decoration: BoxDecoration(
                    color: AppColors.filesBoxShadowColor,
                    borderRadius: BorderRadius.circular(AppDimens.x3s),
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  width: 80,
                  height: 12,
                  decoration: BoxDecoration(
                    color: AppColors.filesBoxShadowColor,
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
              color: AppColors.filesBoxShadowColor,
              borderRadius: BorderRadius.circular(AppDimens.x5s),
            ),
            child: Assets.svg.icFlage.svg(
              width: AppDimens.xs,
              height: AppDimens.xs,
            ),
          ),
          const SizedBox(width: AppDimens.fXS),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                detailsModel.typeName ?? '',
                style: context.labelMedium?.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0.02,
                ),
              ),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: detailsModel.startTime ?? '',
                      style: context.labelMedium?.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.02,
                      ),
                    ),
                    TextSpan(
                      text: ': ',
                      style: context.labelMedium?.copyWith(
                        color: context.labelMedium?.color?.withValues(
                          alpha: .5,
                        ),
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0.02,
                      ),
                    ),
                    TextSpan(
                      text: detailsModel.endTime ?? '',
                      style: context.labelMedium?.copyWith(
                        color: context.labelMedium?.color?.withValues(
                          alpha: .5,
                        ),
                        fontSize: 12,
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
