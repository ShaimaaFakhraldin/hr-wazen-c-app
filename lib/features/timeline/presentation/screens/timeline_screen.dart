import 'package:flutter/material.dart';
import 'package:hr_wazen/features/timeline/timeline.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/widgets/custom_action_app_bar.dart';
import 'package:hr_wazen/shared/widgets/custom_app_bar.dart';

class TimelineScreen extends StatefulWidget {
  const TimelineScreen({super.key});

  @override
  State<TimelineScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<TimelineScreen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return const Scaffold(
      appBar: CustomAppBar(
        name: 'Employee',
        job: 'Senior flutter developer ',
        image: '',
      ),
      body: MainBody(
        isScrollable: false,
        header: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
        mainView: HomeMainView(),
      ),
    );
  }
}
