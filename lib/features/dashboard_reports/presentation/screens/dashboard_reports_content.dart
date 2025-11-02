part of 'dashboard_reports_screen.dart';

class DashboardReportsContent extends StatefulWidget {
  const DashboardReportsContent({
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
                  // await context.read<DashboardReportsCubit>();
                },
                error: AppExceptions(message: widget.error),
              ),
            ],
          )
        : Container();
  }
}
