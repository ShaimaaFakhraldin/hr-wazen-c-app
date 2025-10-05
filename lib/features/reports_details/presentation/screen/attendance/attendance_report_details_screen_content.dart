part of 'attendance_report_details_screen.dart';

class _AttendanceReportDetailsScreenContent extends StatelessWidget {
  const _AttendanceReportDetailsScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AttendenceReportDetailsCubit>().state;
    final selectedDate = context
        .watch<AttendenceReportDetailsCubit>()
        .selectedDate;
    // Extract date and list from state
    final List<PermissionDetailsData?>? reportDetails = state.maybeWhen(
      loadReportDetailsList: (details, _) => details,
      orElse: () => [],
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
        mainView: SizedBox(),
      ),
    );
  }
}
