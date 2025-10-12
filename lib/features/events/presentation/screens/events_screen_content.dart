part of 'events_screen.dart';

class _EventsScreenContent extends StatelessWidget {
  const _EventsScreenContent({required this.events});

  final List<EventsModel> events;

  @override
  Widget build(BuildContext context) {
    return PageContainer(
      verticalPadding: 0,
      child: ListView.separated(
        separatorBuilder: (context, index) => const SizedBox(
          height: 10,
        ),
        itemCount: events.length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) => EventsWidget(
          onTap: () {
            context.read<EventCubit>().markEventAsSeen(
              events[index].id.toString(),
            );
          },
          eventsData: events[index],
        ),
      ),
    );
  }
}
