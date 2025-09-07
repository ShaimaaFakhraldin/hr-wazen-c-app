import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:hr_wazen/shared/report_details/report_details_model.dart';

class ReportDetailsCard extends StatelessWidget {
  const ReportDetailsCard({
    required this.detailsModel,
    this.loading = false,
    super.key,
  });
  final ReportDetailsModel detailsModel;
  final bool loading;

  SvgPicture _getIconForTitle(int type, bool isLoading, BuildContext context) {
    switch (type) {
      case 1:
        return Assets.svg.startWork.svg(
          width: AppDimens.xs,
          height: AppDimens.xs,
          colorFilter: loading
              ? ColorFilter.mode(
                  context.shimmerColor,
                  BlendMode.srcIn,
                )
              : null,
        );
      case 2:
        return Assets.svg.startBreak.svg(
          width: AppDimens.xs,
          height: AppDimens.xs,
          colorFilter: loading
              ? ColorFilter.mode(
                  context.shimmerColor,
                  BlendMode.srcIn,
                )
              : null,
        );
      case 3:
        return Assets.svg.endBreak.svg(
          width: AppDimens.xs,
          height: AppDimens.xs,
          colorFilter: loading
              ? ColorFilter.mode(
                  context.shimmerColor,
                  BlendMode.srcIn,
                )
              : null,
        );
      case 4:
        return Assets.svg.endWork.svg(
          width: AppDimens.xs,
          height: AppDimens.xs,
          colorFilter: loading
              ? ColorFilter.mode(
                  context.shimmerColor,
                  BlendMode.srcIn,
                )
              : null,
        );
      default:
        return Assets.svg.icAlert.svg(
          width: AppDimens.xs,
          height: AppDimens.xs,
          colorFilter: loading
              ? ColorFilter.mode(
                  context.shimmerColor,
                  BlendMode.srcIn,
                )
              : null,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final icon = _getIconForTitle(detailsModel.type, loading, context);

    return MainCardWidget(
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
                  color: Colors.black,
                  fontSize: 12,
                  fontFamily: '29LT Bukra',
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0.02,
                ),
              ),
              const Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: '08:55:23 ',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        fontFamily: '29LT Bukra',
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.02,
                      ),
                    ),
                    TextSpan(
                      text: 'ص',
                      style: TextStyle(
                        color: Color(0xFF8A8A8A),
                        fontSize: 12,
                        fontFamily: '29LT Bukra',
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0.02,
                      ),
                    ),
                    TextSpan(
                      text: ': ',
                      style: TextStyle(
                        color: Color(0xFF8A8A8A),
                        fontSize: 12,
                        fontFamily: '29LT Bukra',
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0.02,
                      ),
                    ),
                    TextSpan(
                      text: '08:55:23 ',
                      style: TextStyle(
                        color: Color(0xFF8A8A8A),
                        fontSize: 12,
                        fontFamily: '29LT Bukra',
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.02,
                      ),
                    ),
                    TextSpan(
                      text: 'م',
                      style: TextStyle(
                        color: Color(0xFF8A8A8A),
                        fontSize: 12,
                        fontFamily: '29LT Bukra',
                        fontWeight: FontWeight.w400,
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
