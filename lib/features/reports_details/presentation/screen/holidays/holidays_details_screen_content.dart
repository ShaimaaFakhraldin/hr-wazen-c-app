part of 'holidays_details_screen.dart';

class _HolidaysDetailsScreenContent extends StatelessWidget {
  const _HolidaysDetailsScreenContent({super.key});
  @override
  Widget build(BuildContext context) {
    final state = context.watch<AttendenceReportDetailsCubit>().state;
    final selectedDate = context
        .watch<AttendenceReportDetailsCubit>()
        .selectedDate;
    final reportDetails = state.maybeWhen(
      loadReportDetailsList: (list, _) => list,
      orElse: () => <ReportDetailsModel>[],
    );
    return Scaffold(
      backgroundColor: context.surface,
      body: MainBody(
        header: DateSelectorWidget(
          isSingleMonth: true,
          selectedDate: selectedDate,
          mainColor: context.primary,
          lange: context.l10n.localeName,
          events: const [],
          statusColors: TaskStatusEnum.getTaskStatusColorMap(),
          statusModelKey: 'status',
          eventDateKey: 'startTime',
          onDateSelected: (date, focusedDay) {
            eventBus.fire(RefreshDetailsReportEvent(date));
          },
        ),
        mainView: HolidaysDetailsList(reportModel: reportDetails),
      ),
    );
  }
}
