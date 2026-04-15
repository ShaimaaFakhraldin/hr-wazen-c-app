import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/ext/toast_ext.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:hr_wazen/shared/widgets/custom_open_container.dart';

class TasksList extends StatelessWidget {
  const TasksList({
    required this.tasks,
    super.key,
  });

  final List<TaskModel> tasks;

  @override
  Widget build(BuildContext context) {
    final tasksCubit = context.read<TasksCubit>();

    if (tasks.isEmpty) {
      return const EmptyTasksView();
    }
    return ListView.builder(
      padding: const EdgeInsets.symmetric(
        vertical: AppDimens.x4s,
        horizontal: AppDimens.x4s,
      ),
      itemCount: tasks.length,
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return CustomOpenContainer(
          closedChild: BlocProvider<TasksCubit>.value(
            value: tasksCubit,
            child: TaskItem(
              task: task,
              onChangedStage: (StagesTaskModel stage) {
                if (task.canEdit != true) {
                  context.errorToast(message: 'لا يوجد لديك صلاحية للتعديل');
                  return;
                }
                context.read<TasksCubit>().updateTaskData(
                  isUpdateTaskInfo: false,
                  updateSelectedTask: false,
                  TaskFormRequestModel(
                    stageId: stage.id,
                    taskId: task.id,
                  ),
                );
              },
            ),
          ),
          openChild: BlocProvider<TasksCubit>.value(
            value: tasksCubit,
            child: TaskDetailsScreen(
              isFromList: true,
              task: task,
            ),
          ),
        );
      },
    );
  }
}
