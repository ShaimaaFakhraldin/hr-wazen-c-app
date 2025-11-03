part of 'permission_details_screen.dart';

class _PermissionDetailsScreenContent extends StatelessWidget {
  const _PermissionDetailsScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PermissionReportDetailsCubit>();
    final state = context.watch<PermissionReportDetailsCubit>().state;
    final selectedDate = context
        .watch<PermissionReportDetailsCubit>()
        .selectedDate;
    // Extract date and list from state
    final reportDetails = state.maybeWhen(
      loadReportDetailsList: (details, _) => details,
      orElse: () => <PermissionDetailsData>[],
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
            events: PermissionDetailsData.getEventsMap(cubit.allReports),
            eventDateKey: 'transaction_date',
            eventsColorList: PermissionDetailsData.getStatusColorList(),
          ),
        ),
        mainView: PermissionDetailsList(
          reportModel: reportDetails,
        ),
      ),
    );
  }
}
