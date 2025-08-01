import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/shared/widgets/app_text.dart';
import 'package:hr_wazen/shared/widgets/custom_image.dart';

class AcceptedDeclinedRequestsWidget extends StatelessWidget {
  const AcceptedDeclinedRequestsWidget({required this.title,required this.image, super.key});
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
        horizontal: AppDimens.padding20,
        vertical: AppDimens.x6s,
      ),
      child: Material(
        elevation: 3,
        borderRadius: AppBorders.borderRadiusLg,
        child: Container(
          width: AppDimens.screenWidth(context)*AppDimens.alpha55,
          width: context.screenWidth <=400?
          context.screenWidth*AppDimens.alpha6
              :context.screenWidth*AppDimens.alpha55,
          padding: const EdgeInsets.symmetric(
              horizontal: AppDimens.x3s,
              vertical: AppDimens.x6s),
          decoration: const BoxDecoration(
            color: AppColors.supportiveLight,
            borderRadius: AppBorders.borderRadiusLg,
          ),
          child: Row(
            children: [
              SizedBox(
                width: AppDimens.screenWidth(context)*AppDimens.alpha35,
                width: context.screenWidth*AppDimens.alpha35,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppText(
                      title: 'Request Type',
                      fontSize: AppDimens.fontSize18,
                      maxLines: 2,
                      textOverflow: TextOverflow.ellipsis,
                    ),
                    AppText(
                      title: title,
                      fontSize: AppDimens.fontSize18,
                      maxLines: 1,
                      textOverflow: TextOverflow.ellipsis,
                    ),
                     Text(context.l10n.requestType,
                      maxLines: 1,
                      style: const TextStyle(
                          fontSize: AppDimens.fontSize18,
                          overflow: TextOverflow.ellipsis
                      ),),
                    Text(title,
                      maxLines: 1,
                      style: const TextStyle(
                          fontSize: AppDimens.fontSize18,
                          overflow: TextOverflow.ellipsis
                      ),),
                  ],
                ),
              ),
              const Spacer(),
              appImage(image),
              SvgPicture.asset(
                image,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
