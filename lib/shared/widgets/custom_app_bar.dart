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
              buildWhen: (previous, current) => current.maybeWhen(
                attendSummaryLoaded: (_) => true,
                loadUserModel: (_) => true,
                orElse: () => false,
              ),
              builder: (context, state) {
                final userModel = state.maybeWhen(
                  loadUserModel: (user) => user,
                  orElse: () => context.read<AttendanceCubit>().userModel,
                );
                return Expanded(
                  child: Row(
                    children: [
                      if (userModel.image != null)
                        Image.network(
                          userModel.image!,
                        )
                      else
                        Assets.images.avatar.image(),
                      const SizedBox(
                        width: AppDimens.fXS,
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.isArabic
                                  ? (userModel.nameAr ?? 'مستخدم')
                                  : (userModel.nameEn ?? 'User name'),
                              style: context.labelLarge?.copyWith(
                                color: AppColors.white,
                                fontWeight: FontWeight.bold,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Text(
                              context.isArabic
                                  ? (userModel.jobNameAr ?? 'موظف')
                                  : (userModel.jobNameEn ?? 'Employee'),
                              style: context.labelLarge?.copyWith(
                                color: AppColors.white,
                                overflow: TextOverflow.ellipsis,
                                fontWeight: FontWeight.w500,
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
                InkWell(
                  onTap: () {
                    context.router.pushPath(RoutePaths.notificationScreen);
                  },
                  child: BlocBuilder<NotificationCubit, NotificationState>(
                    buildWhen: (previous, current) => current.maybeWhen(
                      notificationListLoaded: (_) => true,
                      orElse: () => false,
                    ),
                    builder: (context, state) {
                      final notifications = state.maybeWhen(
                        notificationListLoaded: (notifications) =>
                            notifications,
                        orElse: () => null,
                      );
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
                            '${NotificationModel.getUnseen(notifications ?? [])?.length ?? 0}',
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
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 20);
}
