part of 'attendance_report_details_screen.dart';

class _AttendanceReportDetailsScreenContent extends StatelessWidget {
  const _AttendanceReportDetailsScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AttendenceReportDetailsCubit>();
    final state = context.watch<AttendenceReportDetailsCubit>().state;
    final selectedDate = context
        .watch<AttendenceReportDetailsCubit>()
        .selectedDate;
    // Extract date and list from state
    final List<AttendenceDetailsDataAttendance> reportDetails = state.maybeWhen(
      loadReportDetailsList: (details, _) => details,
      orElse: () => [],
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
            onDateSelected: (date, focusedDay) {
              eventBus.fire(RefreshDetailsReportEvent(date));
            },
            backgroundColor: context.primary,
            textColor: Colors.white,
            lange: context.l10n.localeName,
            eventDateKey: 'date',
            events: AttendenceDetailsData.getEventsMap(cubit.allReports),
            eventsColorList: AttendenceDetailsData.getStatusColorList(),
          ),
        ),
        mainView: ReportDetailsListScreen(
          reportModel: reportDetails,
        ),
      ),
    );
  }
}
