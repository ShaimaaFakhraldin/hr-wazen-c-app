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
    final List<HolidayDetailsData> reportDetails = state.maybeWhen(
      loadReportDetailsList: (details, _) => details,
      orElse: () => [],
    );
    return Scaffold(
      backgroundColor: context.surface,
      body: MainBody(
        header: DateSelectorWidget(
          isSingleMonth: true,
          selectedDate: selectedDate,
          mainColor: context.primary,
          lange: context.l10n.localeName,
          events: HolidayDetailsData.getEventsMap(cubit.allReports),
          eventsColorList: HolidayDetailsData.getStatusColorList(cubit.allReports),
          eventDateKey: 'vacation_start_date',
          onDateSelected: (date, focusedDay) {
            eventBus.fire(RefreshDetailsReportEvent(date));
          },
        ),
        mainView: HolidaysDetailsList(reportModel: reportDetails,),
      ),
    );
  }
}
