import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/events/data/models/events_model.dart';
import 'package:hr_wazen/features/events/presentation/cubits/events_cubit.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';

class EventsWidget extends StatelessWidget {
  const EventsWidget({
    required this.eventsData,
    required this.onTap,
    this.isLoading = false,
    super.key,
  });

  final EventsModel eventsData;
  final GestureTapCallback onTap;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: MainCardWidget(
        backgroundColor: eventsData.isSeen
            ? (context.isDarkMode ? const Color(0xff0D0D0D) : context.cardColor)
            : context.primary.withValues(
                alpha: 0.1,
              ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    const SizedBox(width: AppDimens.pS),
                    Container(
                      width: 58,
                      height: 58,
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
                        padding: const EdgeInsetsDirectional.all(
                          15,
                        ),
                        child: ClipRRect(
                          child: Assets.images.screen.svg(
                            colorFilter: isLoading
                                ? ColorFilter.mode(
                                    context.shimmerColor,
                                    BlendMode.srcIn,
                                  )
                                : null,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppDimens.pL),
                  ],
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 5,
                      ),

                      Text(
                        eventsData.eventName ?? 'There is no title',
                        maxLines: 1,
                        style: context.labelMedium?.copyWith(
                          fontSize: AppDimens.fL,
                          overflow: TextOverflow.ellipsis,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(
                        height: 2,
                      ),
                      SizedBox(
                        width: context.screenWidth * AppDimens.a6,
                        child: Text(
                          eventsData.description ?? 'There is no description',
                          maxLines: 2,
                          style: context.labelMedium?.copyWith(
                            fontSize: AppDimens.fS,
                            overflow: TextOverflow.ellipsis,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 2,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                const SizedBox(width: 82),
                Expanded(
                  child: Row(
                    children: [
                      Text(
                        context.l10n.startAt,
                        style: context.labelMedium?.copyWith(
                          color: context.labelMedium?.color?.withValues(
                            alpha: 0.60,
                          ),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        eventsData.createdAt != null
                            ? eventsData.createdAt.toString().toFormattedDate(
                                AppConstants.timeDateFormatPattern,
                              )
                            : '--:--',
                        style: context.labelMedium?.copyWith(
                          color: context.labelMedium?.color?.withValues(
                            alpha: 0.60,
                          ),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
