import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';

/// A widget that displays a list of tasks
class TasksList extends StatelessWidget {
  const TasksList({required this.tasks, super.key, this.onTaskTap});
  final List<TaskModel> tasks;
  final void Function(TaskModel)? onTaskTap;

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return const EmptyTasksView();
    }
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(vertical: AppDimens.paddingM),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return TaskCard(
          task: task,
          onTap: () {
            context.router.pushNamed(RoutePaths.requestDetails);
          },
        );
      },
    );
  }
}
