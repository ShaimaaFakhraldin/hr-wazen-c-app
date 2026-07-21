part of 'owner_notification_screen.dart';

class _OwnerNotificationScreenContent extends StatelessWidget {
  const _OwnerNotificationScreenContent({required this.notificationList});

  final List<OwnerNotificationModel> notificationList;

  Future<void> _openNotification(OwnerNotificationModel notification) async {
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
          onTap: () => _openNotification(notificationList[index]),
        ),
      ),
    );
  }
}
