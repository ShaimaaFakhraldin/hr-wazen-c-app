part of 'attendance_report_details_screen.dart';


class _AttendanceReportDetailsScreenContent extends StatelessWidget {
  const _AttendanceReportDetailsScreenContent({super.key, required this.details});
  final List<ReportDetailsModel> details;
  @override
  Widget build(BuildContext context) {
    final reportDetailsCubit = getIt<AttendenceReportDetailsCubit>();
    return BlocBuilder<AttendenceReportDetailsCubit, AttendenceReportDetailsState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.primary,
          body: Column(
            children: [
              DateSelectorWidget(
                selectedDate: reportDetailsCubit.selectedDate,
                onDateSelected: reportDetailsCubit.onDateSelected,
              ),
              Expanded(child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(AppDimens.spaceLarge),
                  topRight: Radius.circular(AppDimens.spaceLarge),
                ),
                child: Container(
                  color: Colors.white,
                  width: context.screenWidth,
                  child: ReportDetailsList(reportModel: details,),
                ),
              ))
            ],
          ),
        );
      },
    );
  }
}
