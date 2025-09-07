part of 'tasks_screen.dart';

class _TasksContent extends StatelessWidget {
  const _TasksContent({required this.tasks, super.key});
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
      ),
      mainView: PageContainer(
        verticalPadding: 0,

        child: TasksList(tasks: tasks, onTaskTap: (task) {}),
      ),
    );
  }
}
