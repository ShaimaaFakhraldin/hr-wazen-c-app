import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';

class AcceptedDeclinedRequestsWidget extends StatelessWidget {
  const AcceptedDeclinedRequestsWidget({
    required this.title,
    required this.image,
    super.key});
  final String title;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.padding10,
        vertical: AppDimens.x6s,
      ),
      child: Container(
        width: context.screenWidth <=400?
        context.screenWidth*AppDimens.alpha6
            :context.screenWidth*AppDimens.alpha55,
        padding: const EdgeInsets.symmetric(
            horizontal: AppDimens.x3s,
            vertical: AppDimens.x6s),
        decoration:  BoxDecoration(
          color: AppColors.supportiveLight,
          borderRadius: AppBorders.borderRadiusLg,
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowxColor.withValues(alpha: 0.1),
              offset: const Offset(-2, -4),
              blurRadius: 5,
              spreadRadius: 1,
            ),
            BoxShadow(
              color: AppColors.shadowxColor.withValues(alpha: 0.1),
              offset: const Offset(0, 4), // Bottom shadow
              blurRadius: 5,
              spreadRadius: 1,
            ),

          ],

        ),
        child: Row(
          children: [
            SizedBox(
              width: context.screenWidth*AppDimens.alpha35,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   Text(context.l10n.requestType,
                    maxLines: 1,
                    style: const TextStyle(
                        fontSize: AppDimens.fontSize16,
                        color: AppColors.titleReqTypeColor,
                        overflow: TextOverflow.ellipsis
                    ),),
                  Text(title,
                    maxLines: 1,
                    style: const TextStyle(
                        fontSize: AppDimens.fontSize16,
                        color: AppColors.titleEventsColor,
                        overflow: TextOverflow.ellipsis
                    ),),
                ],
              ),
            ),
            const Spacer(),
            SvgPicture.asset(
              image,
            ),
          ],
        ),
      ),
    );
  }
}
