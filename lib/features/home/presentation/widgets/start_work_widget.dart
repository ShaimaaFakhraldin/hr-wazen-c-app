import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/widgets/app_text.dart';
import 'package:hr_wazen/shared/widgets/custom_image.dart';

class StartWorkWidget extends StatelessWidget {
  const StartWorkWidget({required this.title,required this.image, super.key});
  final String title;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppDimens.screenWidth(context)*AppDimens.alpha45,
      height: AppDimens.screenHeight(context)*AppDimens.alpha05,
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.x3s),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: AppBorders.borderRadiusSm10,
        border: Border.all(
          color: AppColors.notificationBorder.withValues(
            alpha: AppDimens.alpha35,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          SizedBox(
            // width: AppDimens.screenWidth(context)*AppDimens.alpha5,
            child: AppText(
              title: title,
              color: AppColors.supportiveLight,
              fontSize: AppDimens.fontSize18,
              textOverflow: TextOverflow.ellipsis,
            ),
          ),
          appImage(image),
        ],
      ),
    );
  }
}
