part of 'notification_screen.dart';

class _NotificationScreenContent extends StatelessWidget {
  const _NotificationScreenContent({required this.notificationList});

  final List<NotificationModel> notificationList;

  @override
  Widget build(BuildContext context) {
    return MainScrollBody(
      header: SecondaryAppbar(
        title: context.l10n.task,
        withMore: true,
        moreWidget: InkWell(
          onTap: () {},
          child: Container(
            height: 24,
            margin: const EdgeInsetsGeometry.directional(end: 28),
            child: Assets.svg.doneRingRound.svg(),
          ),
        ),
      ),
      onRefresh: () async {
        await context.read<NotificationCubit>().loadNotificationList();
      },
      mainView: PageContainer(
        verticalPadding: 0,
        child: ListView.separated(
          separatorBuilder: (context, index) => const SizedBox(
            height: 10,
          ),
          itemCount: notificationList.length,
          shrinkWrap: true,
          itemBuilder: (context, index) => EventsWidget(
            eventsData: EventsData(
              title: 'Online Meeting',
              desc:
                  'Online Meeting With Mobile Developers Team to discuss'
                  ' the new project MyWazen',
              image: '',
              date: '15 july 2025',
              time: '10:30',
            ),
          ),
        ),
      ),
    );
  }
}
