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
                          (notificationModel.isSeen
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
                                notificationModel.title ?? 'None Title',
                                textAlign: TextAlign.right,
                                style: const TextStyle(
                                  color: Color(0xFF15131F),
                                  fontSize: 14,
                                  fontFamily: 'Bahij TheSansArabic',
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                notificationModel.body ?? 'None Body',
                                textAlign: TextAlign.right,
                                style: const TextStyle(
                                  color: Color(0xFF5D6867),
                                  fontSize: 10,
                                  fontFamily: 'Bahij TheSansArabic',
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
                  notificationModel.time ?? 'None Time',
                  style: TextStyle(
                    color: Colors.black.withValues(alpha: 0.40),
                    fontSize: 10,
                    fontFamily: 'Rubik',
                    fontWeight: FontWeight.w300,
                  ),
                ),
                const Spacer(),
                Text(
                  notificationModel.date ?? 'None Date',
                  style: TextStyle(
                    color: Colors.black.withValues(alpha: 0.40),
                    fontSize: 10,
                    fontFamily: 'Rubik',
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
