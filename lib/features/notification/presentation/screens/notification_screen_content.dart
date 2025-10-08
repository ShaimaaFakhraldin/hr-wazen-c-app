part of 'notification_screen.dart';

class _EventsScreenContent extends StatelessWidget {
  const _EventsScreenContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.lightPrimary,
        title: const Text(
          'احدث الفاعليات',
          style: TextStyle(color: AppColors.white),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppDimens.fXS),
        child: ListView.separated(
          separatorBuilder: (context, index) => const SizedBox(
            height: 10,
          ),
          itemCount: 5,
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
