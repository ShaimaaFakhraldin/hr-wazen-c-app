part of 'owner_timeline_screen.dart';

class OwnerTimelineContent extends StatefulWidget {
  const OwnerTimelineContent({
    this.isLoading = false,
    this.isError = false,
    this.error = '',
    super.key,
  });

  final bool isLoading;
  final bool isError;
  final String error;

  @override
  State<OwnerTimelineContent> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<OwnerTimelineContent> {
  @override
  Widget build(BuildContext context) {
    return widget.isError
        ? Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ErrorView(
          onRetry: () async {
          },
          error: AppExceptions(message: widget.error),
        ),
      ],
    )
        : OwnerTimelineMainView(
      isLoading: widget.isLoading,
    );
  }
}
