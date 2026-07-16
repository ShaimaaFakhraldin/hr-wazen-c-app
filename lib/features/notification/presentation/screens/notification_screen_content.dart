part of 'notification_screen.dart';

class _NotificationScreenContent extends StatelessWidget {
  const _NotificationScreenContent({required this.notificationList});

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
          onTap: () => context.read<NotificationCubit>().markNotificationAsSeen(
            notificationList[index].id.toString(),
          ),
        ),
      ),
    );
  }
}
