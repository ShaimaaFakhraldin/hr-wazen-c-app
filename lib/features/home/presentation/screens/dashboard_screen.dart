import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/di/dependencies.dart';
import 'package:hr_wazen/features/home/home.dart';
import 'package:hr_wazen/features/onboarding/presentation/screens/startday_screen_content.dart';
import 'package:hr_wazen/features/tasks/data/dummy/sample_data.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/task_card.dart';
import 'package:hr_wazen/shared/widgets/custom_action_app_bar.dart';
import 'package:hr_wazen/shared/widgets/custom_app_bar.dart';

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
    return Scaffold(
      body: BlocProvider<ActionsCubit>(
        create: (BuildContext context) =>
            getIt<ActionsCubit>()..getSavedAction(),
        child: BlocConsumer<ActionsCubit, ActionsState>(
          listener: (context, state) {
            state.whenOrNull(
              openTask: () {
                context.router.pushNamed(RoutePaths.requestDetails);
              },
            );
          },
          builder: (context, state) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  // App bar
                  customAppbar(
                    context: context,
                    name: 'Shaimaa',
                    job: 'Senior flutter develoer ',
                    image: "",
                  ),
                  //CustomActionApp
                  Container(
                    // color: AppColors.primary,
                    child: CustomActionAppBarWidget(
                      statistics: [
                        {'number': '400', 'unit': 'Days', 'label': 'Late'},
                        {'number': '12', 'unit': 'Hrs', 'label': 'Early'},
                        {'number': '3', 'unit': 'Days', 'label': 'Absent'},
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: _buildSectionTitle('مهام اليوم', 'عرض الجميع'),
                  ),
                  TaskCard(
                    task: SampleData.getTasksForDate(DateTime.now())[0],
                    onTap: () {
                      getIt<ActionsCubit>().navigat();
                    },
                  ),
                  InkWell(
                    onTap: () {},
                    child: _buildSectionTitle(
                      'الفعاليات القادمة',
                      'عرض الجميع',
                    ),
                  ),
                  const SizedBox(height: 200),
                  InkWell(
                    onTap: () {},
                    child: _buildSectionTitle('أحدث الطلبات ', 'عرض الجميع'),
                  ),
                  const SizedBox(height: 200),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, String action) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          InkWell(
            onTap: (){
              _showBottomSheet(context);
            },
            child: Text(
              action,
              style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
void _showBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) => const BottomSheetWithMapScreen(),
  );
}