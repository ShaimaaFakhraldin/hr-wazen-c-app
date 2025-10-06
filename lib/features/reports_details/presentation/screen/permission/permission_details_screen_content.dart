part of 'permission_details_screen.dart';

class _PermissionDetailsScreenContent extends StatelessWidget {
  const _PermissionDetailsScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    final tasksCubit = context.read<PermissionReportDetailsCubit>();
    final state = context.watch<PermissionReportDetailsCubit>().state;
    final selectedDate = context
        .watch<PermissionReportDetailsCubit>()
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
          },   mainColor: context.primary,
            lange: context.l10n.localeName,
            events: PermissionDetailsData.getEventsMap(tasksCubit.allReports),
            eventDateKey: 'transaction_date',
            eventsColorList: PermissionDetailsData.getStatusColorList(tasksCubit.allReports),
        ),
        mainView: PermissionDetailsList(reportModel: reportDetails,),
      ),
    );
  }
}
