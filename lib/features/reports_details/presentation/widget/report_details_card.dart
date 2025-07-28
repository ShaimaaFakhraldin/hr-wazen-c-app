import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/report_details/report_details_model.dart';

class ReportDetailsCard extends StatelessWidget {
  const ReportDetailsCard({
    required this.detailsModel,
    this.loading = false,
    super.key,
  });
  final ReportDetailsModel detailsModel;
  final bool loading;

  SvgPicture _getIconForTitle(int type) {
    switch (type) {
      case 1:
        return Assets.svg.startWork.svg(
          width: AppDimens.xs,
          height: AppDimens.xs,
        );
      case 2:
        return Assets.svg.startBreak.svg(
          width: AppDimens.xs,
          height: AppDimens.xs,
        );
      case 3:
        return Assets.svg.endBreak.svg(
          width: AppDimens.xs,
          height: AppDimens.xs,
        );
      case 4:
        return Assets.svg.endWork.svg(
          width: AppDimens.xs,
          height: AppDimens.xs,
        );
      case 5:
        return Assets.svg.flag.svg(
          width: AppDimens.xs,
          height: AppDimens.xs,
        );
      default:
        return Assets.svg.icAlert.svg(
          width: AppDimens.xs,
          height: AppDimens.xs,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final icon = _getIconForTitle(detailsModel.type);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: AppDimens.paddingS),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color(0xff9B9B9B).withValues(alpha: 0.2),
        ),
        borderRadius: BorderRadius.circular(AppDimens.radiusXL),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppColors.imgContainerColor,
              borderRadius: BorderRadius.circular(AppDimens.x5s),
            ),
            child: icon,
          ),
          const SizedBox(width: AppDimens.spaceSmall10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                detailsModel.label,
                style: const TextStyle(
                  fontSize: AppDimens.fontSize12,
                  color: Colors.black,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                detailsModel.value ?? '',
                style: const TextStyle(
                  fontSize: AppDimens.fontSize12,
                  color: Colors.black,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
