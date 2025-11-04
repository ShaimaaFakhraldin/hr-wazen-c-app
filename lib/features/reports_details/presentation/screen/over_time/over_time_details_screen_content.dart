part of 'over_time_details_screen.dart';
class _OverTimeDetailsScreenContent extends StatelessWidget {
  const _OverTimeDetailsScreenContent();

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<OverTimeReportDetailsCubit>();
    final state = context.watch<OverTimeReportDetailsCubit>().state;
    final selectedDate = context
        .watch<OverTimeReportDetailsCubit>()
        .selectedDate;
    // Extract date and list from state
    final reportDetails = state.maybeWhen(
      loadReportDetailsList: (details, _) => details,
      orElse: OverTimeDetailsData.new,
    );
    return Scaffold(
      backgroundColor: context.surface,
      body: MainScrollBody(
        onRefresh: () async {},
        header: Padding(
          padding: EdgeInsets.only(
            top: MediaQuery.of(context).padding.top + 10,
          ),
          child: DateSelectorWidget(
            isSingleMonth: true,
            selectedDate: selectedDate,
            backgroundColor: context.primary,
            textColor: Colors.white,
            lange: context.l10n.localeName,
            events: OverTimeDetailsData.getEventsMap(cubit.allReports),
            eventsColorList: OverTimeDetailsData.getStatusColorList(),
            eventDateKey: 'date',
            onDateSelected: (date, focusedDay) {
              eventBus.fire(RefreshDetailsReportEvent(date));
            },
          ),
        ),
        mainView: OverTimeDetailsList(reportModel: reportDetails,),
      ),
    );
  }
}
