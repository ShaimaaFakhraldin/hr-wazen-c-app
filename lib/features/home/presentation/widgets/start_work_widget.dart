import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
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
        width: context.screenWidth * AppDimens.alpha45,
        height: context.screenHeight * AppDimens.alpha05,
        decoration: ShapeDecoration(
          shape: RoundedRectangleBorder(
            side: const BorderSide(
              color: Color(0x59E4E4FA),
            ),
            borderRadius: BorderRadius.circular(AppDimens.spaceSmall10),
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
            const SizedBox(
              width: AppDimens.padding10,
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
