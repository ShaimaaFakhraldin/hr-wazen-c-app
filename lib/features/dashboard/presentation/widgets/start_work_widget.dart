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
    super.key, this.width, this.height,
  });
  final String title;
  final String image;
  final VoidCallback onTap;
  final double? width;
  final double? height;
  final bool needToTransform;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width:width?? context.screenWidth * AppDimens.a45,
        height:height?? context.screenHeight * AppDimens.a05,
        decoration: ShapeDecoration(
          shape: RoundedRectangleBorder(
            side: const BorderSide(
              color: Color(0x59E4E4FA),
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
                style: context.titleSmall!.copyWith(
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
