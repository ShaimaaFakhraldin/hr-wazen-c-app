part of 'timeline_screen.dart';

class TimelineContent extends StatefulWidget {
  const TimelineContent({
    this.isLoading = false,
    this.isError = false,
    this.error = '',
    super.key,
  });

  final bool isLoading;
  final bool isError;
  final String error;

  @override
  State<TimelineContent> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<TimelineContent> {
  @override
  Widget build(BuildContext context) {
    return widget.isError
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
        :const FinanceHomeWidget();
    // TimelineMainView(
    //         isLoading: widget.isLoading,
    //       );
  }
}
