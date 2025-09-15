part of 'permission_details_screen.dart';

class _PermissionDetailsScreenContent extends StatelessWidget {
  const _PermissionDetailsScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AttendenceReportDetailsCubit>().state;
    final selectedDate = context
        .watch<AttendenceReportDetailsCubit>()
        .selectedDate;
    // Extract date and list from state
    final List<PermissionDetailsData> reportDetails = state.maybeWhen(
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
        ),
        mainView: PermissionDetailsList(reportModel: reportDetails,),
      ),
    );
  }
}
