import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendance_cubit.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendence_state.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/list/empty_tasks_view.dart';
import 'package:hr_wazen/features/timeline/presentation/cubits/biometric/biometric_cubit.dart';
import 'package:hr_wazen/features/timeline/presentation/cubits/biometric/biometric_state.dart';
import 'package:hr_wazen/features/notification/presentation/cubits/notification_cubit.dart';
import 'package:hr_wazen/features/timeline/presentation/cubits/timeline_cubit.dart';
import 'package:hr_wazen/features/timeline/timeline.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/shared.dart';

part 'timeline_content.dart';

@RoutePage()
class TimelineScreen extends StatelessWidget {
  const TimelineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<TimelineCubit>(
          create: (_) => getIt<TimelineCubit>()..loadTimeLine(),
        ),
        BlocProvider<NotificationCubit>(
          create: (_) => getIt<NotificationCubit>()..sendFcm(),
        ),
      ],
      child: Scaffold(
        body: MainScrollBody(
          onRefresh: () async {
            await context.read<TimelineCubit>().loadTimeLine();
          },
          header: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomAppBar(),
              BlocConsumer<AttendanceCubit, AttendanceState>(
                builder: (context, state) {
                  final model = context
                      .read<AttendanceCubit>()
                      .attendanceSummaryModel;
                  return CustomActionAppBarWidget(
                    initialDate: context.read<AttendanceCubit>().selectedDate,
                    statistics: [
                      {
                        'number': '${model.days}',
                        'unit': context.l10n.days,
                        'label': context.l10n.late,
                      },
                      {
                        'number': '${model.delayHours}',
                        'unit': context.l10n.hours,
                        'label': context.l10n.early,
                      },
                      {
                        'number': '${model.absenceDays}',
                        'unit': context.l10n.days,
                        'label': context.l10n.absent,
                      },
                    ],
                    onDateSelected:
                        (DateTime selectedDay, DateTime focusedDay) {
                          context.read<AttendanceCubit>().getAttendSummary(
                            false,
                            datetime: selectedDay,
                          );
                        },
                  );
                },
                listener: (BuildContext context, AttendanceState state) {},
              ),
              const StartWorkSection(),
              const SizedBox(
                height: 10,
              ),

              // Main view
            ],
          ),
          mainView: const _TimelineView(),
        ),
      ),
    );
  }
}

class _TimelineView extends StatelessWidget {
  const _TimelineView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TimelineCubit, TimeLineState>(
      listener: (previous, current) {
        current.maybeWhen(
          taskStatusUpdating: () {
            DialogLoading.showLoading(context: context);
          },
          taskStatusUpdated: () {
            DialogLoading.hideLoading();
            context.successToast(
              message: context.l10n.updatedSuccess,
            );
          },

          taskStatusUpdateError: (AppExceptions error) {
            DialogLoading.hideLoading();
            context.errorToast(
              message: error.message ?? '',
            );
          },
          orElse: () {},
        );
      },

      buildWhen: (previous, current) => current.maybeWhen(
        timeLineLEmpty: () => true,
        timeLineLoading: () => true,
        timeLineLError: (_) => true,
        timeLineLLoaded: (list) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        return state.maybeWhen(
          initial: () => const SizedBox(),
          timeLineLoading: () => const TimelineContent(
            isLoading: true,
          ),
          timeLineLEmpty: () {
            return const EmptyTasksView();
          },
          timeLineLError: (error) => TimelineContent(
            isError: true,
            error: error.message ?? context.l10n.somethingWentWrong,
          ),
          timeLineLLoaded: (timeline) => const TimelineContent(),
          orElse: () {
            return const SizedBox.shrink();
          },
        );
      },
    );
  }
}
