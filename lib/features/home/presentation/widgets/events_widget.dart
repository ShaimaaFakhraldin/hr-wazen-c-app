import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/home/data/models/events_data.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class EventsWidget extends StatelessWidget {
  const EventsWidget({required this.eventsData, super.key});
  final EventsData eventsData;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.padding10,
        vertical: AppDimens.x6s,
      ),
      child: Container(
        width: context.screenWidth*0.9,
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimens.padding10,
          // vertical: AppDimens.x6s,
        ),
        decoration: BoxDecoration(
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
            Container(
              width: AppDimens.padding50,
              height: AppDimens.padding50,
              decoration: BoxDecoration(
                borderRadius: AppBorders.borderRadiusLg,
                gradient: LinearGradient(
                  colors: [
                    AppColors.blueSquare,
                    AppColors.blueSquare.withValues(alpha: 0),
                  ],
                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                ),
              ),
              child: Center(
                child: eventsData.image != ''
                    ? Image.network(eventsData.image)
                    : SvgPicture.asset(Assets.images.screen.path),
              ),
            ),
            const SizedBox(width: AppDimens.spaceSmall),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: context.screenWidth * AppDimens.alpha4,
                        child: Text(
                          eventsData.title,
                          maxLines: 1,
                          style: const TextStyle(
                            fontSize: AppDimens.fontSize12,
                            color: AppColors.titleEventsColor,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      const Spacer(),
                      SizedBox(
                        // width: context.screenWidth <= 400
                        //     ? context.screenWidth * AppDimens.alpha2
                        //     : context.screenWidth * AppDimens.alpha25,
                        child: Text(
                          eventsData.date,
                          maxLines: 1,
                          style: const TextStyle(
                            fontSize: AppDimens.fontSize12,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2,),
                  SizedBox(
                    width: context.screenWidth * AppDimens.alpha6,
                    child: Text(
                      eventsData.desc,
                      maxLines: 2,
                      style: const TextStyle(
                        fontSize: AppDimens.fontSize11,
                        color: AppColors.descEventsColor,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  const SizedBox(height: 2,),
                  Row(
                    children: [
                      Text(
                        context.l10n.startAt,
                        style: TextStyle(
                          fontSize: AppDimens.fontSize12,
                          color: AppColors.primaryTextDark.withValues(
                            alpha: AppDimens.alpha6,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        eventsData.time,
                        style: const TextStyle(
                          fontSize: AppDimens.fontSize12,
                          overflow: TextOverflow.ellipsis,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
