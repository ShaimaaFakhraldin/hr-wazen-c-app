part of 'tasks_screen.dart';

class _TasksContent extends StatelessWidget {
  const _TasksContent();


  @override
  Widget build(BuildContext context) {
    final tasksCubit = context.read<TasksCubit>();

    return MainScrollBody(
      onRefresh: () async {
        await tasksCubit.onDateSelected(tasksCubit.selectedDate);
      },
      header: BlocBuilder<TasksCubit, TasksState>(
          builder: (context, state) {
            return DateSelectorWidget(
              selectedDate: tasksCubit.selectedDate,
              onDateSelected: (date, focusedDay) {
                tasksCubit.onDateSelected(date);
              },
              mainColor: context.primary,
              lange: context.l10n.localeName,
              events: TaskModel.getEventsMap(tasksCubit.allTasks),
              eventDateKey: 'startDate',
              eventsColorList: TaskModel.getStatusColorList(
                  tasksCubit.allTasks),
            );
          }
      ),
      mainView: PageContainer(
        verticalPadding: 0,

        child: BlocBuilder<TasksCubit, TasksState>(
            builder: (context, state) {
              return TasksList(tasks: tasksCubit.tasksDay);
            }
        ),
      ),
    );
  }
}
