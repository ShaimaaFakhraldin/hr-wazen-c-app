part of 'owner_notification_screen.dart';

class _OwnerNotificationScreenContent extends StatelessWidget {
  const _OwnerNotificationScreenContent({required this.notificationList});

  final List<NotificationModel> notificationList;

  @override
  Widget build(BuildContext context) {
    return PageContainer(
      verticalPadding: 0,
      child: ListView.separated(
        separatorBuilder: (context, index) => const SizedBox(
          height: 10,
        ),
        itemCount: notificationList.length,
        itemBuilder: (context, index) => NotificationItem(
          index: index,
          notificationModel: notificationList[index],
          onTap: () =>
              context.read<OwnerNotificationCubit>().markNotificationAsSeen(
                notificationList[index].id.toString(),
              ),
        ),
      ),
    );
  }
}
