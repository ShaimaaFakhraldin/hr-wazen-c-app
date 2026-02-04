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
      header: Container(),

      mainView: BlocBuilder<TasksCubit, TasksState>(
          builder: (context, state) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  DateSelectorWidget(
                    selectedDate: tasksCubit.selectedDate,
                    onDateSelected: (date, focusedDay) {
                      tasksCubit.onDateSelected(date);
                    },
                    backgroundColor: context.primary,
                    textColor: Colors.white,
                    lange: context.l10n.localeName,
                    // Ensure this list is being generated from 'allTasks'
                    events: TaskModel.getEventsMap(tasksCubit.allTasks),
                    eventDateKey: 'startDate',
                    // Check if your widget uses this key to find the color inside the map
                    // If your widget is custom, make sure it looks for event['color']
                    eventsColorList: TaskModel.getStatusColorList(tasksCubit.allTasks),
                  ),
                  Container(
                    color: context.primary,
                    width: context.screenWidth,

                    child: Container(
                        margin: const EdgeInsetsGeometry.only(top: 10),
                        decoration: BoxDecoration(
                          color: context.surface,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(AppDimens.sm),
                            topRight: Radius.circular(AppDimens.sm),
                          ),
                        ),
                        child: TasksList(tasks: tasksCubit.tasksDay)),
                  ),

                ],
              ),
            );
          }
      ),
    );
  }
}
