import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/notification/data/models/notification_model.dart';
import 'package:hr_wazen/features/notification/presentation/cubits/notification_cubit.dart';

class NotificationItem extends StatelessWidget {
  const NotificationItem({
    required this.notificationModel,
    required this.index,
    this.isLoading = false,

    super.key,
  });

  final NotificationModel notificationModel;
  final int index;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.read<NotificationCubit>().markNotificationAsSeen(
          notificationModel.id.toString(),
        );
      },
      child: Column(
        children: [
          IntrinsicHeight(
            child: Row(
              children: [
                Container(
                  height: 80,
                  width: 4,
                  decoration: ShapeDecoration(
                    color: notificationModel.randomMock(index).color,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                // Main card
                Expanded(
                  child: Container(
                    height: 80,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    decoration: ShapeDecoration(
                      color:
                          (notificationModel.seen == 1
                                  ? Colors.grey
                                  : notificationModel.randomMock(index).color)
                              .withValues(
                                alpha: 0.1,
                              ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Row(
                      children: [
                        // SVG icon
                        SvgPicture.asset(
                          notificationModel.randomMock(index).iconPath,
                          width: 30,
                          height: 30,
                          colorFilter: isLoading
                              ? ColorFilter.mode(
                                  context.shimmerColor,
                                  BlendMode.srcIn,
                                )
                              : null,
                        ),
                        const SizedBox(width: 10),

                        // Texts
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                notificationModel.title ??
                                    context.l10n.noneTitle,
                                textAlign: TextAlign.right,
                                style: context.labelMedium?.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                notificationModel.body ?? context.l10n.noneBody,
                                textAlign: TextAlign.right,
                                style: context.labelMedium?.copyWith(
                                  color: context.labelMedium?.color?.withValues(
                                    alpha: .5,
                                  ),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsetsGeometry.only(top: 5, right: 10, left: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notificationModel.time ?? context.l10n.noneTime,
                  style: context.labelMedium?.copyWith(
                    color: context.labelMedium?.color?.withValues(
                      alpha: .5,
                    ),
                    fontSize: 10,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                const Spacer(),
                Text(
                  notificationModel.date ?? context.l10n.noneDate,
                  style: context.labelMedium?.copyWith(
                    color: context.labelMedium?.color?.withValues(
                      alpha: .5,
                    ),
                    fontSize: 10,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
