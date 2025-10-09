part of 'timeline_screen.dart';

class TimelineContent extends StatefulWidget {
  const TimelineContent({
    required this.timeLineModel,
    this.isLoading = false,
    this.isError = false,
    this.error = '',
    super.key,
  });

  final TimeLineModel timeLineModel;
  final bool isLoading;
  final bool isError;
  final String error;

  @override
  State<TimelineContent> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<TimelineContent>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      body: MainScrollBody(
        onRefresh: () async {
          await context.read<TimelineCubit>().loadTimeLine();
        },
        header: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CustomAppBar(),
            BlocConsumer<AttendanceCubit, AttendanceState>(
              builder: (context, state) {
                final model = context
                    .read<AttendanceCubit>()
                    .attendanceSummaryModel;
                return CustomActionAppBarWidget(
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
              },
              listener: (BuildContext context, AttendanceState state) {},
            ),
            const StartWorkSection(),
            const SizedBox(
              height: 10,
            ),

            // Main view
          ],
        ),
        mainView: widget.isError
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ErrorView(
                    onRetry: () async {
                      await context.read<TimelineCubit>().loadTimeLine();
                    },
                    error: AppExceptions(message: widget.error),
                  ),
                ],
              )
            : TimelineMainView(
                isLoading: widget.isLoading,
              ),
      ),
    );
  }
}
