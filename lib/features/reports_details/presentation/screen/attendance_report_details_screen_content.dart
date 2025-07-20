part of 'attendance_report_details_screen.dart';

class _AttendanceReportDetailsScreenContent extends StatefulWidget {
  const _AttendanceReportDetailsScreenContent({super.key});

  @override
  State<_AttendanceReportDetailsScreenContent> createState() =>
      _AttendanceReportDetailsScreenContentState();
}

class _AttendanceReportDetailsScreenContentState
    extends State<_AttendanceReportDetailsScreenContent> {
  @override
  Widget build(BuildContext context) {
    final reportDetailsCubit = getIt<AttendenceReportDetailsCubit>();
    return BlocBuilder<AttendenceReportDetailsCubit, AttendenceReportDetailsState>(
      builder: (context, state) {
        return Scaffold(
          body: Column(
            children: [
              DateSelectorWidget(
                selectedDate: reportDetailsCubit.selectedDate,
                onDateSelected: reportDetailsCubit.onDateSelected,
              ),
            ],
          ),
        );
      },
    );
  }
}
