import 'package:flutter/material.dart';
<<<<<< hotfix/gerl-isuess
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/widgets/app_text.dart';
import 'package:hr_wazen/shared/widgets/custom_image.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';

class StartWorkWidget extends StatelessWidget {
  const StartWorkWidget({required this.title,required this.image, super.key});
  final String title;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppDimens.screenWidth(context)*AppDimens.alpha45,
      height: AppDimens.screenHeight(context)*AppDimens.alpha05,
      width: context.screenWidth*AppDimens.alpha45,
      height: context.screenHeight*AppDimens.alpha05,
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

            child: Text(title,
              style: const TextStyle(
                color: AppColors.supportiveLight,
                fontSize: AppDimens.fontSize18,
                overflow: TextOverflow.ellipsis,
              ),),
          ),
          SvgPicture.asset(
            image,
          ),
        ],
      ),
    );
  }
}
