import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/dashboard/presentation/cubits/bottom_nav_cubit.dart';
import 'package:hr_wazen/features/requests/presentation/widgets/section_title_widget.dart';
import 'package:hr_wazen/features/requests/requests.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:hr_wazen/features/timeline/timeline.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/widgets/page_container.dart';
import 'package:skeletonizer/skeletonizer.dart';

class TimelineMainView extends StatelessWidget {
  const TimelineMainView({super.key, this.isLoading = false});

  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      ignoreContainers: true,
      enabled: isLoading,
      containersColor: context.shimmerColor,
      child: PageContainer(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () {
                  // context.read<BottomNavCubit>().changePage(page: 1);
                },
                child: const SectionTitleWidget(
                  title: 'مهام اليوم',
                  action: 'عرض الجميع',
                ),
              ),
              const SizedBox(
                height: AppDimens.fXS,
              ),
              TaskItem(
                task: TaskModel.mock(),
              ),
              const SizedBox(
                height: AppDimens.x2s,
              ),
              InkWell(
                onTap: () {
                  context.router.pushPath(RoutePaths.newEvents);
                },
                child: const SectionTitleWidget(
                  title: 'الفعاليات القادمة',
                  action: 'عرض الجميع',
                ),
              ),
              const SizedBox(
                height: AppDimens.fXS,
              ),
              SizedBox(
                height: context.screenHeight < 700
                    ? context.screenHeight * AppDimens.a17
                    : context.screenHeight > 855
                    ? context.screenHeight * AppDimens.a12
                    : context.screenHeight * AppDimens.a14,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: 2,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) => EventsWidget(
                    eventsData: EventsData(
                      title: 'Online Meeting',
                      desc:
                          'Online Meeting With Mobile Developers Team to discuss'
                          ' the new project MyWazen',
                      image: '',
                      date: '15 july 2025',
                      time: '10:30',
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: AppDimens.x2s,
              ),
              InkWell(
                onTap: () {
                  context.read<BottomNavCubit>().changePage(page: 3);
                },
                child: const SectionTitleWidget(
                  title: 'أحدث الطلبات ',
                  action: 'عرض الجميع',
                ),
              ),

              const SizedBox(
                height: AppDimens.x2s,
              ),
              Text(
                context.l10n.acceptedRequests,
                style: const TextStyle(
                  fontSize: AppDimens.fL,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: AppDimens.fXS,
              ),
              SizedBox(
                height: context.screenHeight > 855
                    ? context.screenHeight * AppDimens.a09
                    : context.screenHeight * AppDimens.a12,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: 2,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) =>
                      AcceptedDeclinedRequestsWidget(
                        title: 'زيادة مرتب',
                        // this value from backend
                        image: Assets.images.acceptCircle.path,
                        date: '',
                        no: '',
                      ),
                ),
              ),
              const SizedBox(
                height: AppDimens.x2s,
              ),
              Text(
                context.l10n.declinedRequests,
                style: const TextStyle(
                  fontSize: AppDimens.fL,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: AppDimens.fXS,
              ),
              SizedBox(
                height: context.screenHeight > 855
                    ? context.screenHeight * AppDimens.a09
                    : context.screenHeight * AppDimens.a12,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: 2,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) =>
                      AcceptedDeclinedRequestsWidget(
                        title: 'رفع التأمين',
                        // this value from backend
                        image: Assets.images.declinedCircle.path,
                        date: '',
                        no: '',
                      ),
                ),
              ),
              const SizedBox(
                height: AppDimens.x2s,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
