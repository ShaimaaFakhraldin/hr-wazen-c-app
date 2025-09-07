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
        horizontal: AppDimens.padding20,
        vertical: AppDimens.x6s,
      ),
      child: Material(
        elevation: 3,
        borderRadius: AppBorders.borderRadiusLg,
        child: Container(
          width: context.screenWidth,
          padding: EdgeInsets.symmetric(
            horizontal: AppDimens.x3s,
            vertical: hasPadding ? 0 : AppDimens.x3s,
          ),
          decoration: const BoxDecoration(
            color: AppColors.supportiveLight,
            borderRadius: AppBorders.borderRadiusLg,
          ),
          child: Row(
            children: [
              SvgPicture.asset(Assets.images.clock.path),
              const SizedBox(width: AppDimens.spaceSmall),
              SizedBox(
                width: context.screenWidth * AppDimens.alpha5,
                child: Text(
                  title,
                  maxLines: context.screenHeight > 700 ? 2 : 1,
                  style: const TextStyle(
                    fontSize: AppDimens.fontSize16,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              const Spacer(),
              SvgPicture.asset(Assets.images.acceptSquare.path),
              const SizedBox(width: AppDimens.spaceSmall),
              SvgPicture.asset(Assets.images.declineSquare.path),
            ],
          ),
        ),
      ),
    );
  }
}
