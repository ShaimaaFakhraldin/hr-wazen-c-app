import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';

class StartWorkWidget extends StatelessWidget {
  const StartWorkWidget({required this.title, required this.image, super.key});
  final String title;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.screenWidth * AppDimens.alpha45,
      height: context.screenHeight * AppDimens.alpha05,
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
            child: Text(
              title,
              style: const TextStyle(
                color: AppColors.supportiveLight,
                fontSize: AppDimens.fontSize18,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          SvgPicture.asset(image),
        ],
      ),
    );
  }
}
