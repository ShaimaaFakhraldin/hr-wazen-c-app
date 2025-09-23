part of 'attendance_report_details_screen.dart';

class _AttendanceReportDetailsScreenContent extends StatelessWidget {
  const _AttendanceReportDetailsScreenContent({super.key});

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
          onDateSelected: (date, focusedDay) {
            eventBus.fire(RefreshDetailsReportEvent(date));
          },
          mainColor: context.primary,
          lange: context.l10n.localeName,
          events: const [],
          statusColors: TaskStatusEnum.getTaskStatusColorMap(),
          statusModelKey: 'status',
          eventDateKey: 'startTime',
        ),
        mainView: ReportDetailsList(reportModel: reportDetails),
      ),
    );
  }
}
