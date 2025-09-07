import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';

class AcceptedDeclinedRequestsWidget extends StatelessWidget {
  const AcceptedDeclinedRequestsWidget({
    required this.title,
    required this.image,
    super.key,
  });
  final String title;
  final String image;

  @override
  Widget build(BuildContext context) {
    return MainCardWidget(
      child: SizedBox(
        width: context.screenWidth <= 400
            ? context.screenWidth * AppDimens.alpha6
            : context.screenWidth * AppDimens.alpha55,
        child: Row(
          children: [
            SizedBox(
              width: context.screenWidth * AppDimens.alpha35,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    context.l10n.requestType,
                    maxLines: 1,
                    style: const TextStyle(
                      fontSize: AppDimens.fontSize16,
                      color: AppColors.titleReqTypeColor,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    title,
                    maxLines: 1,
                    style: const TextStyle(
                      fontSize: AppDimens.fontSize16,
                      color: AppColors.titleEventsColor,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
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
