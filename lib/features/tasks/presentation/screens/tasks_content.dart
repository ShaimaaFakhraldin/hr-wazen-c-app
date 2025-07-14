part of 'tasks_screen.dart';

class _TasksContent extends StatelessWidget {
  const _TasksContent({required this.tasks, super.key});
  final List<TaskModel> tasks;

  @override
  Widget build(BuildContext context) {
    final tasksCubit = getIt<TasksCubit>();
    return BlocBuilder<TasksCubit, TasksState>(
      buildWhen: (previous, current) {
        return current.maybeWhen(
          loadTasksList: (_) => true,
          onDateSelected: (_) => true,
          orElse: () => false,
        );
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.primary,
          body: Column(
            children: [
              DateSelectorWidget(
                selectedDate: tasksCubit.selectedDate,
                onDateSelected: tasksCubit.onDateSelected,
              ),

              // Tasks list
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: TasksList(tasks: tasks, onTaskTap: (task) {}),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
