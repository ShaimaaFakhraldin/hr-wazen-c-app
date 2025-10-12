import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/dashboard/presentation/cubits/bottom_nav_cubit.dart';
import 'package:hr_wazen/features/events/data/models/events_model.dart';
import 'package:hr_wazen/features/events/presentation/widgets/events_widget.dart';
import 'package:hr_wazen/features/requests/presentation/widgets/section_title_widget.dart';
import 'package:hr_wazen/features/requests/requests.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:hr_wazen/features/timeline/data/models/time_line_model.dart';
import 'package:hr_wazen/features/timeline/presentation/cubits/timeline_cubit.dart';
import 'package:hr_wazen/features/timeline/timeline.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:hr_wazen/shared/widgets/page_container.dart';
import 'package:skeletonizer/skeletonizer.dart';

class TimelineMainView extends StatelessWidget {
  const TimelineMainView({
    super.key,
    this.isLoading = false,
  });
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final timeLineModel =
        context
            .watch<TimelineCubit>()
            .timeLineModel;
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
                  context.read<BottomNavCubit>().changePage(page: 1);
                },
                child: SectionTitleWidget(
                  title: context.l10n.todayTasks,
                  action: context.l10n.viewAll,
                ),
              ),
              const SizedBox(
                height: AppDimens.fXS,
              ),
              if (timeLineModel.task != null)
                TaskItem(
                  task: timeLineModel.task!,
                  onChangedStage: (StagesTaskModel stage) {
                    context.read<TimelineCubit>().updateTaskData(
                      TaskFormRequestModel(
                        stageId: stage.id,
                        taskId: timeLineModel.task!.id,
                      ),
                    );
                  },
                )
              else
                MainCardWidget(
                  child: SizedBox(
                    height: 100,
                    child: Center(
                      child: Text(
                        context.l10n.noTasksRecently,
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                          color: Color(0xFF888888),
                          fontSize: 14,
                          fontFamily: 'Manrope',
                          fontWeight: FontWeight.w600,
                          height: 1.60,
                        ),
                      ),
                    ),
                  ),
                ),

              const SizedBox(
                height: AppDimens.x2s,
              ),
              InkWell(
                onTap: () {
                  context.router.pushPath(RoutePaths.newEvents);
                },
                child: SectionTitleWidget(
                  title: context.l10n.upcomingEvents,
                  action: context.l10n.viewAll,
                ),
              ),
              const SizedBox(
                height: AppDimens.fXS,
              ),
              if (timeLineModel.news != null)
                EventsWidget(
                    onTap: () {},
                    eventsData: timeLineModel.news!.copyWith(isSeen: true)

                )
              else
                MainCardWidget(
                  child: SizedBox(
                    height: 100,
                    child: Center(
                      child: Text(
                        context.l10n.noUpcomingEvents,
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                          color: Color(0xFF888888),
                          fontSize: 14,
                          fontFamily: 'Manrope',
                          fontWeight: FontWeight.w600,
                          height: 1.60,
                        ),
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
                child: SectionTitleWidget(
                  title: context.l10n.latestRequests,
                  action: context.l10n.viewAll,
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
              if (timeLineModel.acceptedRequests != null &&
                  timeLineModel.acceptedRequests!.data.isNotEmpty)
                SizedBox(
                  height: context.screenHeight > 855
                      ? context.screenHeight * AppDimens.a09
                      : context.screenHeight * AppDimens.a12,
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: timeLineModel.acceptedRequests!.data.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) =>
                        AcceptedDeclinedRequestsWidget(
                          isLoading: false,
                          title:
                          timeLineModel
                              .acceptedRequests!
                              .data[index]
                              .name ??
                              'No name found',
                          image: Assets.images.acceptCircle.path,
                          date:
                          timeLineModel
                              .acceptedRequests!
                              .data[index]
                              .createdAt ??
                              'No date  found',
                          no:
                          (timeLineModel
                              .acceptedRequests!
                              .data[index]
                              .companyNo ??
                              0)
                              .toString(),
                        ),
                  ),
                )
              else
                MainCardWidget(
                  child: SizedBox(
                    height: 100,
                    child: Center(
                      child: Text(
                        context.l10n.noAcceptedRequests,
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                          color: Color(0xFF888888),
                          fontSize: 14,
                          fontFamily: 'Manrope',
                          fontWeight: FontWeight.w600,
                          height: 1.60,
                        ),
                      ),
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
              if (timeLineModel.rejectedRequests != null &&
                  timeLineModel.rejectedRequests!.data.isNotEmpty)
                SizedBox(
                  height: context.screenHeight > 855
                      ? context.screenHeight * AppDimens.a09
                      : context.screenHeight * AppDimens.a12,
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: timeLineModel.rejectedRequests?.data.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) =>
                        AcceptedDeclinedRequestsWidget(
                          isLoading: false,
                          title:
                          timeLineModel
                              .rejectedRequests!
                              .data[index]
                              .name ??
                              'No name found',
                          image: Assets.images.acceptCircle.path,
                          date:
                          timeLineModel
                              .rejectedRequests!
                              .data[index]
                              .createdAt ??
                              'No date  found',
                          no:
                          (timeLineModel
                              .rejectedRequests!
                              .data[index]
                              .companyNo ??
                              0)
                              .toString(),
                        ),
                  ),
                )
              else
                MainCardWidget(
                  child: SizedBox(
                    height: 100,
                    child: Center(
                      child: Text(
                        context.l10n.noRejectedRequests,
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                          color: Color(0xFF888888),
                          fontSize: 14,
                          fontFamily: 'Manrope',
                          fontWeight: FontWeight.w600,
                          height: 1.60,
                        ),
                      ),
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
