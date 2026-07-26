part of 'owner_notification_screen.dart';

class _OwnerNotificationScreenContent extends StatelessWidget {
  const _OwnerNotificationScreenContent({required this.notificationList});

  final List<OwnerNotificationModel> notificationList;

  Future<void> _openNotification(
    BuildContext context,
    OwnerNotificationModel notification,
  ) async {
    if (notification.readAt == null) {
      context.read<OwnerNotificationCubit>().markNotificationAsSeen(
        notification.id,
      );
    }

    final meta = notification.meta;
    final entityId = meta?.entityId;
    if (meta?.screen == 'tasks' && entityId != null) {
      await context.router.push(TaskDetailsWidgetRoute(taskId: entityId));
      return;
    }

    if (meta?.screen == 'approval') {
      context.read<OwnerReportsCubit>().changeTab(0);
      await context.router.push(const OwnerReportRoute());
      return;
    }

    final url = notification.data.url;
    if (url == null || url.isEmpty) return;
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return PageContainer(
      verticalPadding: 0,
      child: ListView.separated(
        separatorBuilder: (context, index) => const SizedBox(
          height: 10,
        ),
        itemCount: notificationList.length,
        itemBuilder: (context, index) => OwnerNotificationItem(
          notificationModel: notificationList[index],
          onTap: () => _openNotification(context, notificationList[index]),
        ),
      ),
    );
  }
}
