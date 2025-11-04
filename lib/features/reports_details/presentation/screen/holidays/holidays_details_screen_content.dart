part of 'holidays_details_screen.dart';

class _HolidaysDetailsScreenContent extends StatelessWidget {
  const _HolidaysDetailsScreenContent({super.key});
  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<HolidayReportDetailsCubit>();
    final state = context.watch<HolidayReportDetailsCubit>().state;
    final selectedDate = context
        .watch<HolidayReportDetailsCubit>()
        .selectedDate;
    // Extract date and list from state
    final reportDetails = state.maybeWhen(
      loadReportDetailsList: (details, _) => details,
      orElse: () => <HolidayDetailsData>[],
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
            events: HolidayDetailsData.getEventsMap(cubit.allReports),
            eventsColorList: HolidayDetailsData.getStatusColorList(),
            eventDateKey: 'vacation_start_date',
            onDateSelected: (date, focusedDay) {
              eventBus.fire(RefreshDetailsReportEvent(date));
            },
          ),
        ),
        mainView: HolidaysDetailsList(reportModel: reportDetails,),
      ),
    );
  }
}
