part of 'tasks_screen.dart';

class _TasksContent extends StatelessWidget {
  const _TasksContent({required this.tasks});

  final List<TaskModel> tasks;

  @override
  Widget build(BuildContext context) {
    final tasksCubit = context.read<TasksCubit>();
    return MainBody(
      header: DateSelectorWidget(
        selectedDate: tasksCubit.selectedDate,
        onDateSelected: (date, focusedDay) {
          tasksCubit.onDateSelected(date);
        },
        mainColor: context.primary,
        lange: context.l10n.localeName,
        events: TaskModel.getEventsMap(tasksCubit.allTasks),
        eventDateKey: 'vacation_start_date',
        eventsColorList: TaskModel.getStatusColorList(tasksCubit.allTasks),
      ),
      mainView: PageContainer(
        verticalPadding: 0,

        child: TasksList(tasks: tasksCubit.tasksDay),
      ),
    );
  }
}
