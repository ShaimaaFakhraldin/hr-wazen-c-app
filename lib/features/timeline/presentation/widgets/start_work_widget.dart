import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/app.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';

class StartWorkWidget extends StatelessWidget {
  const StartWorkWidget({
    required this.title,
    required this.image,
    required this.onTap,
    this.needToTransform = false,
    super.key,
  });

  final String title;
  final String image;
  final VoidCallback onTap;
  final bool needToTransform;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: context.screenWidth * AppDimens.a45,
        height: context.screenHeight * AppDimens.a05,
        decoration: ShapeDecoration(
          shape: RoundedRectangleBorder(
            side: BorderSide(
              color: ThemeColors.ghostWhite.withValues(alpha: .20),
            ),
            borderRadius: BorderRadius.circular(AppDimens.fXS),
          ),
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              child: Text(
                title,
                style: context.labelMedium?.copyWith(
                  color: AppColors.white,
                  fontSize: AppDimens.fL,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            const SizedBox(
              width: AppDimens.fXS,
            ),
            if (needToTransform)
              SvgPicture.asset(image)
            else
              SvgPicture.asset(image),
          ],
        ),
      ),
    );
  }
}
