import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';

class StartWorkWidget extends StatelessWidget {
  const StartWorkWidget({
    required this.title,
    required this.image,
    required this.onTap, super.key});
  final String title;
  final String image;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: context.screenWidth * AppDimens.alpha45,
        height: context.screenHeight * AppDimens.alpha05,
        padding: const EdgeInsets.symmetric(horizontal: AppDimens.padding20),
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
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              child: Text(
                title,
                style: const TextStyle(
                  color: AppColors.supportiveLight,
                  fontSize: AppDimens.fontSize14,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            const SizedBox(width: AppDimens.padding10,),
            SvgPicture.asset(image),
          ],
        ),
      ),
    );
  }
}
