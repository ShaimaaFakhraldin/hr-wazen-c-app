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
      // header: BlocBuilder<TasksCubit, TasksState>(
      //     builder: (context, state) {
      //       return DateSelectorWidget(
      //         selectedDate: tasksCubit.selectedDate,
      //         onDateSelected: (date, focusedDay) {
      //           tasksCubit.onDateSelected(date);
      //         },
      //         mainColor: context.primary,
      //         lange: context.l10n.localeName,
      //         events: TaskModel.getEventsMap(tasksCubit.allTasks),
      //         eventDateKey: 'startDate',
      //         eventsColorList: TaskModel.getStatusColorList(
      //             tasksCubit.allTasks),
      //       );
      //     }
      // ),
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
                    mainColor: context.primary,
                    lange: context.l10n.localeName,
                    events: TaskModel.getEventsMap(tasksCubit.allTasks),
                    eventDateKey: 'startDate',
                    eventsColorList: TaskModel.getStatusColorList(
                        tasksCubit.allTasks),
                  ),
                  Container(
                    color: context.primary,
                    width: context.screenWidth,

                    child: Container(
                        margin: EdgeInsetsGeometry.only(top: 10),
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
