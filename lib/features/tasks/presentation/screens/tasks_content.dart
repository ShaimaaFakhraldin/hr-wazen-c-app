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
        mainColor: context.primary,
        lange: context.l10n.localeName,
        events: _getEventsMap(),
        statusColors: TaskStatusEnum.getTaskStatusColorMap(),
        eventDateKey: 'startTime',
        statusModelKey: 'status',
      ),
      mainView: PageContainer(
        verticalPadding: 0,

        child: TasksList(tasks: tasks, onTaskTap: (task) {}),
      ),
    );
  }

  List<Map<String, dynamic>> _getEventsMap() {
    final List<Map<String, dynamic>> eventsList = [];
    for (final task in SampleData.getSampleTasks()) {
      eventsList.add(task.toMap());
    }
    return eventsList;
  }

  static String _colorToHexString(Color color) {
    return '#${color.value.toRadixString(16).substring(2).toUpperCase()}';
  }
}
