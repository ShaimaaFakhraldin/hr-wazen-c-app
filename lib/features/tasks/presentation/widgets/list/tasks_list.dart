import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:hr_wazen/shared/widgets/custom_open_container.dart';

class TasksList extends StatelessWidget {
  const TasksList({required this.tasks, super.key, this.onTaskTap});
  final List<TaskModel> tasks;
  final void Function(TaskModel)? onTaskTap;

  @override
  Widget build(BuildContext context) {
    final tasksCubit = context.read<TasksCubit>();

    if (tasks.isEmpty) {
      return const EmptyTasksView();
    }
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(vertical: AppDimens.paddingM),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return CustomOpenContainer(
          closedChild: BlocProvider<TasksCubit>.value(
            value: tasksCubit,
            child: TaskItem(
              task: task,
            ),
          ),
          openChild: BlocProvider<TasksCubit>.value(
            value: tasksCubit,
            child: const RequestDetailsScreen(),
          ),
        );
      },
    );
  }
}
