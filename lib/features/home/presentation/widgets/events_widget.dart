import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/shared/widgets/app_text.dart';
import 'package:hr_wazen/shared/widgets/custom_image.dart';

class EventsWidget extends StatelessWidget {
  const EventsWidget({
    required this.title,
    required this.desc,
    required this.image,
    required this.date,
    required this.time,
    super.key,});
  final String title;
  final String desc;
  final String image;
  final String date;
  final String time;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.padding20,
      ),
      child: Material(
        elevation: 3,
        borderRadius: AppBorders.borderRadiusLg,
        child: Container(
          width: AppDimens.screenWidth(context),
          padding: const EdgeInsets.symmetric(
              horizontal: AppDimens.x3s,
              vertical: AppDimens.x6s),
          decoration: const BoxDecoration(
            color: AppColors.supportiveLight,
            borderRadius: AppBorders.borderRadiusLg,
          ),
          child: Row(
            children: [
              Container(
                width: AppDimens.padding50,
                height: AppDimens.padding50,
                decoration: BoxDecoration(
                  borderRadius: AppBorders.borderRadiusLg,
                  gradient: LinearGradient(
                    colors: [
                      AppColors.blueSquare,
                      AppColors.blueSquare.withValues(alpha: 0)
                  ],
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight,
                  ),
                ),
                child: Center(child: appImage(image)),
              ),
              const SizedBox(width: AppDimens.spaceSmall,),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        SizedBox(
                          width:AppDimens.screenWidth(context)*AppDimens.alpha4,
                          child: AppText(
                            title: title,
                            fontSize: AppDimens.fontSize16,
                            maxLines: 1,
                            textOverflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const Spacer(),
                        SizedBox(
                          width: AppDimens.screenWidth(context)*AppDimens.alpha25,
                          child: AppText(
                            title: date,
                            fontSize: AppDimens.fontSize16,
                            maxLines: 1,
                            textOverflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: AppDimens.screenWidth(context)*AppDimens.alpha6,
                      child: AppText(
                        title: desc,
                        fontSize: AppDimens.fontSize14,
                        maxLines: 2,
                        textOverflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Row(
                      children: [
                        AppText(
                          title: 'Start at : ',
                          fontSize: AppDimens.fontSize14,
                          textOverflow: TextOverflow.ellipsis,
                          color: AppColors.primaryTextDark.withValues(
                            alpha: AppDimens.alpha6,
                          ),
                        ),
                        AppText(
                          title: time,
                          fontSize: AppDimens.fontSize14,
                          textOverflow: TextOverflow.ellipsis,
                          fontWeight: FontWeight.bold,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
