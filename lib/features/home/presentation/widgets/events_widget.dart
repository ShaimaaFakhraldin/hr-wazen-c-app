import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/home/data/models/events_data.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:hr_wazen/shared/widgets/cached_image.dart';

class EventsWidget extends StatelessWidget {
  const EventsWidget({required this.eventsData, super.key});
  final EventsData eventsData;

  @override
  Widget build(BuildContext context) {
    return MainCardWidget(
      child: SizedBox(
        width: context.screenWidth * 0.82,
        child: Row(
          children: [
            Container(
              width: AppDimens.padding50,
              height: AppDimens.padding50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(13),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    const Color(0x0003A5C5),
                    context.primary,
                    context.primary,
                  ],
                ),
              ),
              child: Padding(
                padding: EdgeInsetsDirectional.all(
                  eventsData.image.isNotEmpty ? 7 : 15,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.all(
                    Radius.circular(eventsData.image.isNotEmpty ? 13 : 0),
                  ),
                  child: CachedImage(
                    imageUrl: eventsData.image,
                    placeholder: SvgPicture.asset(Assets.images.screen.path),
                    radius: 0,
                  ),
                ),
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
                      Expanded(
                        child: Text(
                          eventsData.title,
                          maxLines: 1,
                          style: const TextStyle(
                            fontSize: AppDimens.fontSize12,
                            color: AppColors.titleEventsColor,
                            overflow: TextOverflow.ellipsis,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      Text(
                        eventsData.date,
                        maxLines: 1,
                        style: TextStyle(
                          color: Colors.black.withValues(alpha: 0.60),
                          fontWeight: FontWeight.w500,
                          fontSize: AppDimens.fontSize12,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 2,
                  ),
                  SizedBox(
                    width: context.screenWidth * AppDimens.alpha6,
                    child: Text(
                      eventsData.desc,
                      maxLines: 2,
                      style: const TextStyle(
                        fontSize: AppDimens.fontSize11,
                        color: AppColors.descEventsColor,
                        overflow: TextOverflow.ellipsis,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 2,
                  ),
                  Row(
                    children: [
                      Text(
                        context.l10n.startAt,
                        style: TextStyle(
                          color: Colors.black.withValues(alpha: 0.60),
                          fontSize: 12,
                          fontFamily: 'Bahij TheSansArabic',
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        eventsData.time,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 12,
                          fontFamily: 'Bahij TheSansArabic',
                          fontWeight: FontWeight.w500,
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
