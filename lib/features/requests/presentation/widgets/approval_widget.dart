import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class ApprovalWidget extends StatelessWidget {
  const ApprovalWidget({
    required this.title,
    required this.hasPadding,
    super.key,
  });
  final String title;
  final bool hasPadding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.r2XL,
        vertical: AppDimens.x6s,
      ),
      child: Material(
        elevation: 3,
        borderRadius: AppBorders.borderx4sg,
        child: Container(
          width: context.screenWidth,
          padding: EdgeInsets.symmetric(
            horizontal: AppDimens.x3s,
            vertical: hasPadding ? 0 : AppDimens.x3s,
          ),
          decoration: const BoxDecoration(
            color: AppColors.supportiveLight,
            borderRadius: AppBorders.borderx4sg,
          ),
          child: Row(
            children: [
              SvgPicture.asset(Assets.images.clock.path),
              const SizedBox(width: AppDimens.x5_5s),
              SizedBox(
                width: context.screenWidth * AppDimens.a5,
                child: Text(
                  title,
                  maxLines: context.screenHeight > 700 ? 2 : 1,
                  style: const TextStyle(
                    fontSize: AppDimens.fXL,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              const Spacer(),
              SvgPicture.asset(Assets.images.acceptSquare.path),
              const SizedBox(width: AppDimens.x5_5s),
              SvgPicture.asset(Assets.images.declineSquare.path),
            ],
          ),
        ),
      ),
    );
  }
}
