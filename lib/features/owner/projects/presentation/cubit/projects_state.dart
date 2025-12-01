part of 'projects_cubit.dart';

@freezed
class ProjectsState with _$ProjectsState {
  const factory ProjectsState.initial({
    @Default(0) int selectedIndex,
    @Default(false) bool isLoading,
    String? error,
    TasksCountModelData? tasksCount,
    TasksCountModel? tasksSummarySuccess,
    @Default([]) List<TaskModel> ownerTasks,
    @Default(false) bool isLoadingTaskcount,
    @Default(false) bool isLoadingTasksList,
    @Default(false) bool tasksSummaryLoading,
    AppExceptions? tasksSummaryError
}) = _Initial;

  // const factory ProjectsState.tasksSummaryLoading(
  // ) = _TasksSummaryLoading;
  //
  // const factory ProjectsState.tasksSummarySuccess(
  //     TasksCountModel model,
  //     ) = _TasksSummarySuccess;
  // const factory ProjectsState.tasksSummaryError(
  //     AppExceptions error,
  //     TasksCountModel model,
  //     ) = _TasksSummaryError;

}
