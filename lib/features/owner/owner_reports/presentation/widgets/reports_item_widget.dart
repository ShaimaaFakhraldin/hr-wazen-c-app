import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/buttons/icon_custom_button.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart'
    show MainCardWidget;

class ReportsItemWidget extends StatelessWidget {
  const ReportsItemWidget({
    required this.title,
    required this.subtitle,
    this.onTap,
    this.isLoading = false,
    super.key,
  });

  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: MainCardWidget(
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppDimens.x4s),
              decoration: ShapeDecoration(
                color: isLoading
                    ? context.shimmerColor
                    : context.primary.withValues(alpha: 0.110),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: isLoading
                  ? const SizedBox(width: AppDimens.x2s, height: AppDimens.x2s)
                  : SvgPicture.asset(
                      Assets.svg.icLate.path,
                      width: AppDimens.x2s,
                      height: AppDimens.x2s,
                    ),
            ),
            const SizedBox(
              width: AppDimens.fXL,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: context.bodyMedium?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(
                    height: AppDimens.pXS,
                  ),
                  Text(
                    subtitle,
                    style: context.bodyMedium?.copyWith(
                      color: context.bodyMedium?.color?.withValues(alpha: .6),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            IconCustomButton(
              onTap: () {},
              svgIconPath: Assets.svg.icSetting.path,
            ),
          ],
        ),
      ),
    );
  }
}
