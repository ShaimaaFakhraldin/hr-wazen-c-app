part of 'over_time_details_screen.dart';
class _OverTimeDetailsScreenContent extends StatelessWidget {
  const _OverTimeDetailsScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<OverTimeReportDetailsCubit>();
    final state = context.watch<OverTimeReportDetailsCubit>().state;
    final selectedDate = context
        .watch<OverTimeReportDetailsCubit>()
        .selectedDate;
    // Extract date and list from state
    final OverTimeDetailsData reportDetails = state.maybeWhen(
      loadReportDetailsList: (details, _) => details,
      orElse: () => OverTimeDetailsData(),
    );
    return Scaffold(
      backgroundColor: context.surface,
      body: MainScrollBody(
        isScrollable: false,
        header: DateSelectorWidget(
          isSingleMonth: true,
          selectedDate: selectedDate,
          mainColor: context.primary,
          lange: context.l10n.localeName,
          events: OverTimeDetailsData.getEventsMap(cubit.allReports),
          eventsColorList: OverTimeDetailsData.getStatusColorList(),
          eventDateKey: 'date',
          onDateSelected: (date, focusedDay) {
            eventBus.fire(RefreshDetailsReportEvent(date));
          },
        ),
        mainView: OverTimeDetailsList(reportModel: reportDetails,),
      ),
    );
  }
}
