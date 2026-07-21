import 'dart:convert';

import 'package:auto_route/auto_route.dart';
import 'package:badges/badges.dart' as badges;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendance_cubit.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendence_state.dart';
import 'package:hr_wazen/features/notification/data/models/notification_model.dart';
import 'package:hr_wazen/features/notification/presentation/cubits/notification_cubit.dart';
import 'package:hr_wazen/features/owner/owner_notification/presentation/cubits/owner_notification_cubit.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<AttendanceCubit, AttendanceState>(
          listener: (context, state) {},
        ),
        BlocListener<NotificationCubit, NotificationState>(
          listener: (context, state) {},
        ),
      ],
      child: Container(
        color: context.primary,
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).viewPadding.top + 20,
          right: AppDimens.fL,
          bottom: AppDimens.fM,
          left: AppDimens.fL,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BlocBuilder<AttendanceCubit, AttendanceState>(
        builder: (context, state) {
          final userModel = state.maybeWhen(
            loadUserModel: (user) => user,
            orElse: () => context.read<AttendanceCubit>().userModel,
          );

          return Expanded(
            child: Row(
              children: [
                // Constrained Image
                SizedBox(
                  width: 45,
                  height: 45,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: (userModel.avatar != null && userModel.avatar!.isNotEmpty)
                      ? _buildProfileImage(userModel.avatar!)
                      : _buildAvatar()
                  ),
                ),
                const SizedBox(width: AppDimens.fXS),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        context.isArabic
                            ? (userModel.nameAr ?? '...')
                            : (userModel.nameEn ?? '...'),
                        maxLines: 1,
                        style: context.labelLarge?.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.bold,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(

                    userModel.role=='employee' ?
                    context.isArabic
                        ? (userModel.jobNameAr ?? '')
                        : (userModel.jobNameEn ?? ''):
                        userModel.role ??'',
                        maxLines: 1,
                        style: context.labelLarge?.copyWith(
                          color: AppColors.white,
                          overflow: TextOverflow.ellipsis,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      if (userModel.role != 'employee')
                        Text(
                          context.isArabic
                              ? (userModel.companyNameAr ?? '')
                              : (userModel.companyNameEn ?? ''),
                          maxLines: 1,
                          style: context.labelLarge?.copyWith(
                            color: AppColors.white,
                            overflow: TextOverflow.ellipsis,
                            fontWeight: FontWeight.w400,
                            fontSize: 11,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
        ),

            Row(
              children: [
                InkWell(
                  onTap: () {
                    context.infoToast(message: context.l10n.comingSoon);
                  },
                  child: Container(
                    height: AppDimens.p4XL,
                    width: AppDimens.p4XL,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.white.withValues(
                          alpha: AppDimens.a35,
                        ),
                      ),
                      borderRadius: AppBorders.borderRadiusSm10,
                    ),
                    child: badges.Badge(
                      badgeContent: Text(
                        '0',
                        style: context.labelMedium?.copyWith(
                          fontSize: 8,
                          color: AppColors.white,
                        ),
                      ),
                      position: badges.BadgePosition.topStart(
                        start: 2,
                      ),
                      child: Center(
                        child: Assets.images.message1.svg(),
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  width: AppDimens.fXS,
                ),
                Builder(
                  builder: (context) {
                    final userModel =
                        context.read<AttendanceCubit>().userModel;
                    final isEmployee = userModel.role == 'employee';

                    return InkWell(
                      onTap: () {
                        isEmployee
                            ? context.router.pushPath(
                                RoutePaths.notificationScreen,
                              )
                            : context.router.pushPath(
                                RoutePaths.ownerNotificationScreen,
                              );
                      },
                      child: isEmployee
                          ? BlocBuilder<NotificationCubit, NotificationState>(
                              buildWhen: (previous, current) =>
                                  current.maybeWhen(
                                    notificationListLoaded: (_) => true,
                                    orElse: () => false,
                                  ),
                              builder: (context, state) {
                                final notifications = state.maybeWhen(
                                  notificationListLoaded: (notifications) =>
                                      notifications,
                                  orElse: () => null,
                                );
                                return _NotificationBadge(
                                  unreadCount: NotificationModel.getUnseen(
                                    notifications ?? [],
                                  ).length,
                                );
                              },
                            )
                          : BlocBuilder<OwnerNotificationCubit,
                              OwnerNotificationState>(
                              buildWhen: (previous, current) =>
                                  current.maybeWhen(
                                    notificationListLoaded: (_) => true,
                                    orElse: () => false,
                                  ),
                              builder: (context, state) {
                                final notifications = state.maybeWhen(
                                  notificationListLoaded: (notifications) =>
                                      notifications,
                                  orElse: () => null,
                                );
                                return _NotificationBadge(
                                  unreadCount: (notifications ?? [])
                                      .where((n) => n.readAt == null)
                                      .length,
                                );
                              },
                            ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 40);
}

class _NotificationBadge extends StatelessWidget {
  const _NotificationBadge({required this.unreadCount});

  final int unreadCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppDimens.p4XL,
      width: AppDimens.p4XL,
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.white.withValues(
            alpha: AppDimens.a35,
          ),
        ),
        borderRadius: AppBorders.borderRadiusSm10,
      ),
      child: badges.Badge(
        badgeContent: Text(
          '$unreadCount',
          style: context.labelMedium?.copyWith(
            fontSize: 8,
            color: AppColors.white,
          ),
        ),
        position: badges.BadgePosition.topStart(
          start: 2,
        ),
        child: Center(
          child: Assets.images.notification1.svg(),
        ),
      ),
    );
  }
}

Widget _buildProfileImage(String imageSource) {
  const double width = 45;
  const double height = 45;

  // 1. Check if it's a Base64 string
  if (imageSource.startsWith('data:image')) {
    try {
      // Remove the "data:image/png;base64," prefix to get the actual data
      final base64String = imageSource.split(',').last;
      return Image.memory(
        base64Decode(base64String),
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => _buildAvatar(),
      );
    } catch (e) {
      return _buildAvatar();
    }
  }

  // 2. Otherwise, treat it as a Network URL
  return Image.network(
    imageSource,
    width: width,
    height: height,
    fit: BoxFit.cover,
    errorBuilder: (context, error, stackTrace) => _buildAvatar(),
    loadingBuilder: (context, child, loadingProgress) {
      if (loadingProgress == null) return child;
      return Container(
        width: width,
        height: height,
        color: Colors.grey[200],
        child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
      );
    },
  );
}

Widget _buildAvatar() {
  return Assets.images.avatar.image(
    width: 45,
    height: 45,
    fit: BoxFit.cover,
  );
}