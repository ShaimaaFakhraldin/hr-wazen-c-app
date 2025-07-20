part of 'tasks_screen.dart';

class _TasksContent extends StatelessWidget {
  const _TasksContent({required this.tasks, super.key});
  final List<TaskModel> tasks;

  @override
  Widget build(BuildContext context) {
    final tasksCubit = context.read<TasksCubit>();
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: context.screenHeight + (context.screenHeight * .5),
          ),
          child: Column(
            children: [
              DateSelectorWidget(
                selectedDate: tasksCubit.selectedDate,
                onDateSelected: tasksCubit.onDateSelected,
              ),
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppDimens.spaceLarge),
                    topRight: Radius.circular(AppDimens.spaceLarge),
                  ),

                  child: Container(
                    color: Colors.white,
                    width: context.screenWidth,

                    child: TasksList(tasks: tasks, onTaskTap: (task) {}),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
