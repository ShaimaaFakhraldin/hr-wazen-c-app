import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class ApprovalWidget extends StatelessWidget {
  const ApprovalWidget({required this.title, super.key});
  final String title;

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
          width: AppDimens.screenWidth(context),
          padding: const EdgeInsets.symmetric(horizontal: AppDimens.x3s,vertical: AppDimens.x3s),
          width: context.screenWidth,
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimens.x3s,
            vertical: AppDimens.x3s,
          ),
          decoration: const BoxDecoration(
            color: AppColors.supportiveLight,
            borderRadius: AppBorders.borderRadiusLg,
          ),
          child: Row(
            children: [
              appImage(Assets.images.clock.path),
              const SizedBox(width: AppDimens.spaceSmall,),
              SizedBox(
                width: AppDimens.screenWidth(context)*AppDimens.alpha5,
                child: AppText(
                  title: title,
                  fontSize: AppDimens.fontSize18,
                  maxLines: 2,
                  textOverflow: TextOverflow.ellipsis,
                ),
              ),
              const Spacer(),
              appImage(Assets.images.acceptSquare.path),
              const SizedBox(width: AppDimens.spaceSmall,),
              appImage(Assets.images.declineSquare.path)
              SvgPicture.asset(Assets.images.clock.path),
              const SizedBox(width: AppDimens.spaceSmall),
              SizedBox(
                width: context.screenWidth * AppDimens.alpha5,
                child: Text(
                  title,
                  maxLines: 2,
                  style: const TextStyle(
                    fontSize: AppDimens.fontSize18,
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
