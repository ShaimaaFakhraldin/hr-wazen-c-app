import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/widgets/app_text.dart';
import 'package:hr_wazen/shared/widgets/custom_image.dart';

AppBar customAppbar({
  required BuildContext context,
  required String name,
  required String job,
  required String image,
}) {
  return AppBar(
    actionsPadding: const EdgeInsets.symmetric(horizontal: AppDimens.padding20),
    backgroundColor: AppColors.primary,
    title: Row(
      children: [
        appImage(image),
        const SizedBox(width: AppDimens.padding10),
        SizedBox(
          width: context.screenWidth * AppDimens.alpha35,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                title: name,
                fontSize: AppDimens.fontSize18,
                color: AppColors.ghostWhite,
                textOverflow: TextOverflow.ellipsis,
              ),
              AppText(
                title: job,
                fontSize: AppDimens.fontSize16,
                color: AppColors.ghostWhite,
                textOverflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    ),
    actions: [
      Container(
        height: AppDimens.padding40,
        width: AppDimens.padding40,
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColors.notificationBorder.withValues(
              alpha: AppDimens.alpha35,
            ),
          ),
          borderRadius: AppBorders.borderRadiusSm10,
          // color: AppColors.darkSecondary,
        ),
        child: Center(child: appImage(Assets.images.message1.path)),
      ),
      const SizedBox(width: AppDimens.padding10),
      Container(
        height: AppDimens.sm,
        width: AppDimens.sm,
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColors.notificationBorder.withValues(
              alpha: AppDimens.alpha35,
            ),
          ),
          borderRadius: AppBorders.borderRadiusSm10,
          // color: AppColors.darkSecondary,
        ),
        child: Center(child: appImage(Assets.images.notification1.path)),
      ),
    ],
  );
}
