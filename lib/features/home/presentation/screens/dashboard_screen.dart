import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/features/home/home.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/widgets/custom_action_app_bar.dart';
import 'package:hr_wazen/shared/widgets/custom_app_bar.dart';
import 'package:hr_wazen/shared/widgets/page_container.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return const Scaffold(
      backgroundColor: AppColors.lightPrimary,
      appBar: CustomAppBar(
        name: 'Employee',
        job: 'Senior flutter developer ',
        image: '',
      ),
      body: MainBody(
        maxHeight: AppDimens.alpha2,
        header: PageContainer(
          verticalPadding: 0,
          child: Column(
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
        ),
        mainView: HomeMainView(),
      ),
    );
  }
}
