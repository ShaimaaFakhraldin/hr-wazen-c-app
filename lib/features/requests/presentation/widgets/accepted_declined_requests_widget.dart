import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';

class AcceptedDeclinedRequestsWidget extends StatelessWidget {
  const AcceptedDeclinedRequestsWidget({
    required this.title,
    required this.image,
    required this.date,
    required this.isLoading,
    required this.no,
    super.key,
  });

  final String title;
  final String image;
  final String date;
  final String no;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.screenWidth <= 400
          ? context.screenWidth * AppDimens.a6
          : context.screenWidth * AppDimens.a55,
      height: 120,
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.x7s,
        vertical: AppDimens.x6s,
      ),
      child: MainCardWidget(
        child: Row(
          children: [
            SizedBox(
              width: context.screenWidth * AppDimens.a35,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '#$no',
                    maxLines: 1,
                    style: context.labelMedium?.copyWith(
                      fontSize: AppDimens.x4s,
                      color: context.labelMedium?.color?.withValues(
                        alpha: .5,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    title,
                    maxLines: 1,
                    style: context.labelMedium?.copyWith(
                      fontSize: AppDimens.x3s,
                      overflow: TextOverflow.ellipsis,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    date,
                    maxLines: 1,
                    style: context.labelMedium?.copyWith(
                      fontSize: AppDimens.x4s,
                      color: context.labelMedium?.color?.withValues(
                        alpha: .5,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            SvgPicture.asset(
              image,
              height: 26,
              width: 26,
              colorFilter: isLoading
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
