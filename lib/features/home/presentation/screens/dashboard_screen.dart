import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/home/data/models/events_data.dart';
import 'package:hr_wazen/features/home/home.dart';
import 'package:hr_wazen/features/home/presentation/widgets/bottom_sheet_with_map_widget.dart';
import 'package:hr_wazen/features/home/presentation/widgets/events_widget.dart';
import 'package:hr_wazen/features/home/presentation/widgets/start_work_widget.dart';
import 'package:hr_wazen/features/requests/presentation/widgets/accepted_declined_requests_widget.dart';
import 'package:hr_wazen/features/requests/presentation/widgets/approval_widget.dart';
import 'package:hr_wazen/features/tasks/data/dummy/sample_data.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/task_card.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/shared.dart';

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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // App bar
                  CustomAppBar(
                    name: 'Elasaby',
                    job: 'Senior flutter developer ',
                    image: '',
                  ),
                  //CustomActionApp
                  const ColoredBox(
                    color: AppColors.primary,
                    child: CustomActionAppBarWidget(
                      statistics: [
                        {'number': '400', 'unit': 'Days', 'label': 'Late'},
                        {'number': '12', 'unit': 'Hrs', 'label': 'Early'},
                        {'number': '3', 'unit': 'Days', 'label': 'Absent'},
                      ],
                    ),
                  ),
                  _buildStartWorkSection(),
                  const SizedBox(height: AppDimens.spaceSmall20),
                  InkWell(
                    onTap: () {},
                    child: _buildSectionTitle('مهام اليوم', 'عرض الجميع'),
                  ),
                  const SizedBox(height: AppDimens.spaceSmall10),
                  TaskCard(
                    task: SampleData.getTasksForDate(DateTime.now())[0],
                    onTap: () {
                      getIt<ActionsCubit>().navigat();
                    },
                  ),
                  const SizedBox(height: AppDimens.spaceSmall20),
                  InkWell(
                    onTap: () {},
                    child: _buildSectionTitle(
                      'الفعاليات القادمة',
                      'عرض الجميع',
                    ),
                  ),
                  const SizedBox(height: AppDimens.spaceSmall10),
                  SizedBox(
                    height: context.screenHeight * AppDimens.alpha12,
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: 2,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) => EventsWidget(
                        eventsData: EventsData(
                          title: 'Online Meeting',
                          desc: 'Online Meeting With Mobile Developers Team',
                          image: '',
                          date: '15 july 2025',
                          time: '10:30',
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppDimens.spaceSmall20),
                  InkWell(
                    onTap: () {},
                    child: _buildSectionTitle('أحدث الطلبات ', 'عرض الجميع'),
                  ),
                  const SizedBox(height: AppDimens.spaceSmall10),
                  SizedBox(
                    height: context.screenHeight * AppDimens.alpha08,
                    child: ListView.builder(
                      // shrinkWrap: true,
                      itemCount: 2,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) => const ApprovalWidget(
                        title: 'نقل مشروع X إلي فريق الدعم',
                      ),
                    ),
                  ),
                  const SizedBox(height: AppDimens.spaceSmall20),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimens.padding20,
                    ),
                    child: Text(
                      context.l10n.acceptedRequests,
                      style: const TextStyle(
                        fontSize: AppDimens.fontSize18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppDimens.spaceSmall10),
                  SizedBox(
                    height: context.screenHeight * AppDimens.alpha08,
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: 2,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) =>
                          AcceptedDeclinedRequestsWidget(
                            title: 'زيادة مرتب', // this value from backend
                            image: Assets.images.acceptCircle.path,
                          ),
                    ),
                  ),
                  const SizedBox(height: AppDimens.spaceSmall20),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimens.spaceSmall20,
                    ),
                    child: Text(
                      context.l10n.declinedRequests,
                      style: const TextStyle(
                        fontSize: AppDimens.fontSize18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppDimens.spaceSmall10),
                  SizedBox(
                    height: context.screenHeight * AppDimens.alpha08,
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: 2,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) =>
                          AcceptedDeclinedRequestsWidget(
                            title: 'رفع التأمين', // this value from backend
                            image: Assets.images.declinedCircle.path,
                          ),
                    ),
                  ),
                  const SizedBox(height: AppDimens.spaceSmall20),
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
          Text(
            action,
            style: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStartWorkSection() {
    return Container(
      width: context.screenWidth,
      height: context.screenHeight * AppDimens.alpha1,
      decoration: const BoxDecoration(color: AppColors.primary),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          InkWell(
            onTap: (){
              context.showBottomSheet(const BottomSheetWithMapScreen());
            },
            child: StartWorkWidget(
              title: context.l10n.startWork,
              image: Assets.images.signInCircle.path,
            ),
          ),
          StartWorkWidget(
            title: context.l10n.permission,
            image: Assets.images.flagAlt.path,
          ),
        ],
      ),
    );
  }
}
