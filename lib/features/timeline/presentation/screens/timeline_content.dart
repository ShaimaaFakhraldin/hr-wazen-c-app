part of 'timeline_screen.dart';

class TimelineContent extends StatefulWidget {
  const TimelineContent({
    required this.timeLineModel,
    this.isLoading = false,
    super.key,
  });

  final TimeLineModel timeLineModel;
  final bool isLoading;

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
        isScrollable: false,
        header: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomAppBar(),
            CustomActionAppBarWidget(
              statistics: [
                {'number': '400', 'unit': 'Days', 'label': 'Late'},
                {'number': '12', 'unit': 'Hrs', 'label': 'Early'},
                {'number': '3', 'unit': 'Days', 'label': 'Absent'},
              ],
            ),
            StartWorkSection(),
            SizedBox(
              height: 10,
            ),

            // Main view
          ],
        ),
        mainView: TimelineMainView(
          isLoading: widget.isLoading,
        ),
      ),
    );
  }
}
