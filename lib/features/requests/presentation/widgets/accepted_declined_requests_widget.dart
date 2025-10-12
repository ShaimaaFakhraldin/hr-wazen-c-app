import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';

class AcceptedDeclinedRequestsWidget extends StatelessWidget {
  const AcceptedDeclinedRequestsWidget({
    required this.title,
    required this.image,
    required this.date,
    required this.isLoading,
    required this.no,
    super.key});
  final String title;
  final String image;
  final String date;
  final String no;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.fXS,
        vertical: AppDimens.x6s,
      ),
      child: Container(
        width: context.screenWidth <=400?
        context.screenWidth*AppDimens.a6
            :context.screenWidth*AppDimens.a55,
        height: 100,
        padding: const EdgeInsets.symmetric(
            horizontal: AppDimens.x3s,
            vertical: AppDimens.x6s),
        decoration:  BoxDecoration(
          color: AppColors.supportiveLight,
          borderRadius: AppBorders.borderx4sg,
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
              width: context.screenWidth*AppDimens.a35,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('#$no',
                    maxLines: 1,
                    style: const TextStyle(
                        fontSize: AppDimens.x4s,
                        color: AppColors.titleReqTypeColor,
                        overflow: TextOverflow.ellipsis
                    ),),
                  Text(title,
                    maxLines: 1,
                    style: const TextStyle(
                        fontSize: AppDimens.x3s,
                        color: AppColors.titleEventsColor,
                        overflow: TextOverflow.ellipsis,
                      fontWeight: FontWeight.bold
                    ),),
                  Text(date,
                    maxLines: 1,
                    style: const TextStyle(
                        fontSize: AppDimens.x4s,
                        color: AppColors.titleReqTypeColor,
                        overflow: TextOverflow.ellipsis
                    ),),
                ],
              ),
            ),
            const Spacer(),
            SvgPicture.asset(
              image,
              height: 26,
              width: 26,
              colorFilter:
              isLoading
                  ? ColorFilter.mode(
                context.shimmerColor,
                BlendMode.srcIn,
              )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
