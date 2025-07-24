part of 'attendance_report_details_screen.dart';

class _AttendanceReportDetailsScreenContent extends StatelessWidget {
  const _AttendanceReportDetailsScreenContent({super.key});
  @override
  Widget build(BuildContext context) {
    final state = context.watch<AttendenceReportDetailsCubit>().state;
    final DateTime selectedDate = context
        .watch<AttendenceReportDetailsCubit>()
        .selectedDate;
    // Extract date and list from state
    final List<ReportDetailsModel> reportDetails = state.maybeWhen(
      loadReportDetailsList: (list, _) => list,
      orElse: () => [],
    );
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Column(
        children: [
          DateSelectorWidget(
            selectedDate: selectedDate,
            onDateSelected: (date) {
              eventBus.fire(RefreshDetailsReportEvent(date));
            },
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppDimens.spaceLarge),
                topRight: Radius.circular(AppDimens.spaceLarge),
              ),
              child: Container(
                color: Colors.white,
                width: context.screenWidth,
                child: ReportDetailsList(reportModel: reportDetails),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
