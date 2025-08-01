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
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/home/data/models/events_data.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class EventsWidget extends StatelessWidget {
  const EventsWidget({
    required this.eventsData,
    super.key,});
  final EventsData eventsData;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.padding20,
        vertical: AppDimens.x6s
      ),
      child: Material(
        elevation: 3,
        borderRadius: AppBorders.borderRadiusLg,
        child: Container(
          width: AppDimens.screenWidth(context),
          width: context.screenWidth,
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
                child: Center(
                  child: eventsData.image != ''? Image.network(
                    eventsData.image,
                  ):SvgPicture.asset(
                    Assets.images.screen.path,
                ),
                )
              ),
              const SizedBox(width: AppDimens.spaceSmall,),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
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
                          width:context.screenWidth*AppDimens.alpha4,
                          child: Text(eventsData.title,
                            maxLines:1,
                            style: const TextStyle(
                              fontSize: AppDimens.fontSize16,
                              overflow: TextOverflow.ellipsis,
                            ),),
                        ),
                        const Spacer(),
                        SizedBox(
                          width: context.screenWidth <=400?
                          context.screenWidth*AppDimens.alpha2
                              :context.screenWidth*AppDimens.alpha25,
                          child: Text(eventsData.date,
                            maxLines:1,
                            style: const TextStyle(
                              fontSize: AppDimens.fontSize16,
                              overflow: TextOverflow.ellipsis,
                            ),),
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
                      width: context.screenWidth*AppDimens.alpha6,
                      child: Text(eventsData.desc,
                        maxLines:2,
                        style: const TextStyle(
                            fontSize: AppDimens.fontSize14,
                            overflow: TextOverflow.ellipsis,
                        ),),
                    ),
                    Row(
                      children: [
                        Text(context.l10n.startAt,
                          style: TextStyle(
                              fontSize: AppDimens.fontSize14,
                              color: AppColors.primaryTextDark.withValues(
                                alpha: AppDimens.alpha6,
                              ),
                              overflow: TextOverflow.ellipsis
                          ),),
                        Text(eventsData.time,
                          style: const TextStyle(
                              fontSize: AppDimens.fontSize14,
                              overflow: TextOverflow.ellipsis,
                            fontWeight: FontWeight.bold
                          ),),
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
