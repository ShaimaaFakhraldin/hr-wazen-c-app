part of 'requests_screen.dart';

class _RequestsScreenContent extends StatelessWidget {
  const _RequestsScreenContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.primary,
      appBar: CustomAppBar(),
      body: Column(
        children: [
          BlocConsumer<AttendanceCubit, AttendanceState>(

            builder: (context, state) {
              final model = context
                  .read<AttendanceCubit>()
                  .attendanceSummaryModel;
              return CustomActionAppBarWidget(
                initialDate: context.read<AttendanceCubit>().selectedDate,
                statistics: [
                  {
                    'number': '${model.days}',
                    'unit': 'Days',
                    'label': 'Late',
                  },
                  {
                    'number': '${model.delayHours}',
                    'unit': 'Hrs',
                    'label': 'Early',
                  },
                  {
                    'number': '${model.absenceDays}',
                    'unit': 'Days',
                    'label': 'Absent',
                  },
                ],
                onDateSelected: (DateTime selectedDay, DateTime focusedDay) {
                  context.read<AttendanceCubit>().getAttendSummary(
                    false,
                    datetime: selectedDay,
                  );
                },
              );
            }, listener: (BuildContext context, AttendanceState state) {},
          ),
          const CreateRequest(),
          const MainViewTabBar()
        ],
      ),
    );
  }
}
