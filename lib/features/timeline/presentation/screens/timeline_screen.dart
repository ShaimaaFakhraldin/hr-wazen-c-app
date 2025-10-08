import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/list/empty_tasks_view.dart';
import 'package:hr_wazen/features/timeline/data/models/time_line_model.dart';
import 'package:hr_wazen/features/timeline/presentation/cubits/timeline_cubit.dart';
import 'package:hr_wazen/features/timeline/timeline.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/widgets/custom_action_app_bar.dart';
import 'package:hr_wazen/shared/widgets/custom_app_bar.dart';

part 'timeline_content.dart';

@RoutePage()
class TimelineScreen extends StatelessWidget {
  const TimelineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TimelineCubit>(
      create: (_) => getIt<TimelineCubit>()..loadTimeLine(),
      child: const Scaffold(
        body: _TimelineView(),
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
          orElse: () {},
        );
      },

      buildWhen: (previous, current) => current.maybeWhen(
        timeLineLEmpty: () => true,
        timeLineLoading: () => true,
        timeLineLLoaded: (list) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        final model = TimeLineModel.mock();
        return state.maybeWhen(
          initial: () => const SizedBox(),
          timeLineLoading: () => TimelineContent(
            timeLineModel: model,
            isLoading: true,
          ),
          timeLineLEmpty: () {
            return const EmptyTasksView();
          },
          timeLineLLoaded: (timeline) => TimelineContent(
            timeLineModel: timeline,
          ),
          orElse: () {
            return const SizedBox.shrink();
          },
        );
      },
    );
  }
}
