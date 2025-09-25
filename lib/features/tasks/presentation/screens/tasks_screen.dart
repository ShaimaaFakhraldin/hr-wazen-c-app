import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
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
      // ..initializeMockComments()
      // ..initializeMockUpdates()
      // ..initializeMockAttachments(),
      child: const Scaffold(
        appBar: CustomAppBar(
          name: 'Employee',
          job: 'Senior flutter developer ',
          image: '',
        ),
        body: _TasksView(),
      ),
    );
  }
}

class _TasksView extends StatelessWidget {
  const _TasksView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TasksCubit, TasksState>(
      listener: (previous, current) {
        current.whenOrNull(onDateSelectedChange: (date) {});
      },

      buildWhen: (previous, current) => current.maybeWhen(
        emptyList: () => true,
        loadingList: () => true,
        loadTasksList: (list) => true,
        loadTasksDayList: (list) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        final model = TaskModel.mock();
        return state.maybeWhen(
          initial: () => const SizedBox(),
          loadingList: () => LoadingListView(
            child: TaskItem(
              loading: true,
              task: model,
            ),
          ),
          emptyList: () {
            return const _TasksContent(tasks: []);
          },
          loadTasksList: (list) => _TasksContent(tasks: list),
          loadTasksDayList: (list) => _TasksContent(tasks: list),
          orElse: () {
            return const SizedBox.shrink();
          },
        );
      },
    );
  }
}
