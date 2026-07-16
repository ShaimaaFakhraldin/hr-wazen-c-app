import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/notification/data/models/notification_model.dart';
import 'package:hr_wazen/features/notification/presentation/widgets/notification_item.dart';
import 'package:hr_wazen/features/owner/owner_notification/presentation/cubits/owner_notification_cubit.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secondary_appBar.dart';
import 'package:hr_wazen/shared/shared.dart';

part 'owner_notification_screen_content.dart';

@RoutePage()
class OwnerNotificationScreen extends StatefulWidget {
  const OwnerNotificationScreen({super.key});

  @override
  State<OwnerNotificationScreen> createState() =>
      _OwnerNotificationScreenState();
}

class _OwnerNotificationScreenState extends State<OwnerNotificationScreen> {
  @override
  void initState() {
    super.initState();
    context.read<OwnerNotificationCubit>().loadNotificationList();
  }

  @override
  Widget build(BuildContext context) {
    final notificationCubit = context.read<OwnerNotificationCubit>();
    return BlocProvider.value(
      value: notificationCubit,
      child: Scaffold(
        body: MainScrollBody(
          onRefresh: () async {
            await context.read<OwnerNotificationCubit>().loadNotificationList();
          },
          header: SecondaryAppbar(
            title: 'Notifications',
            withMore: true,
            moreWidget: InkWell(
              onTap: () {
                context
                    .read<OwnerNotificationCubit>()
                    .markAllNotificationsAsSeen();
              },
              child: Container(
                height: 24,
                margin: const EdgeInsetsGeometry.directional(end: 28),
                child: Assets.svg.doneRingRound.svg(),
              ),
            ),
          ),

          mainView: const _OwnerNotificationView(),
        ),
      ),
    );
  }
}

class _OwnerNotificationView extends StatelessWidget {
  const _OwnerNotificationView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OwnerNotificationCubit, OwnerNotificationState>(
      listener: (previous, current) {
        current.maybeWhen(
          markAllAsSeenLoading: () {
            DialogLoading.showLoading(context: context);
          },
          markAllAsSeenSuccess: () {
            DialogLoading.hideLoading();
            context.successToast(
              message: context.l10n.updatedSuccess,
            );
          },
          markAllAsSeenError: (AppExceptions error) {
            DialogLoading.hideLoading();
            context.errorToast(
              message: error.message ?? '',
            );
          },
          markAsSeenLoading: () {
            DialogLoading.showLoading(context: context);
          },
          markAsSeenSuccess: (_) {
            DialogLoading.hideLoading();
            context.successToast(
              message: context.l10n.updatedSuccess,
            );
          },
          markAsSeenError: (AppExceptions error) {
            DialogLoading.hideLoading();
            context.errorToast(
              message: error.message ?? '',
            );
          },
          orElse: () {},
        );
      },

      buildWhen: (previous, current) => current.maybeWhen(
        notificationListEmpty: () => true,
        notificationListLoading: () => true,
        notificationListLoaded: (list) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        return state.maybeWhen(
          initial: () => const SizedBox(),
          notificationListLoading: () => LoadingListView(
            child: NotificationItem(
              index: 0,
              isLoading: true,
              notificationModel: NotificationModel.mock(),
              onTap: () {},
            ),
          ),
          notificationListEmpty: () {
            return const EmptyView(emptyMessage: 'No Notifications Available');
          },
          notificationListLoaded: (list) => _OwnerNotificationScreenContent(
            notificationList: list,
          ),
          orElse: () {
            return const SizedBox.shrink();
          },
        );
      },
    );
  }
}
