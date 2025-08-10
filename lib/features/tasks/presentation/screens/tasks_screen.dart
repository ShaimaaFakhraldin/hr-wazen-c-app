import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:hr_wazen/shared/shared.dart';

part 'tasks_content.dart';

@RoutePage()
class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TasksCubit>(
      create: (_) =>
          getIt<TasksCubit>()
            ..onDateSelected(DateTime.now(), withLoading: true),
      child: Scaffold(
        appBar: CustomAppBar(
          name: 'Elasaby',
          job: 'Senior flutter developer ',
          image: '',
        ),
        body: const _TasksView(),
      ),
    );
  }
}

class _TasksView extends StatelessWidget {
  const _TasksView();

  @override
  Widget build(BuildContext context) {
    final tasksCubit = context.read<TasksCubit>();

    return BlocConsumer<TasksCubit, TasksState>(
      listener: (previous, current) {
        current.whenOrNull(onDateSelectedChange: (date) {});
      },
      builder: (context, state) {
        return state.maybeWhen(
          initial: () => const SizedBox(),
          loading: () => LoadingListView(
            child: TaskCard(
              loading: true,
              task: SampleData.getTasksForDate(DateTime.now())[0],
              onTap: () {
                context.router.pushNamed(RoutePaths.requestDetails);
              },
            ),
          ),
          emptyList: () {
            return const _TasksContent(tasks: []);
          },
          loadTasksList: (list) => _TasksContent(tasks: list),

          orElse: () {
            return Container();
          },
        );
      },
    );
  }
}
