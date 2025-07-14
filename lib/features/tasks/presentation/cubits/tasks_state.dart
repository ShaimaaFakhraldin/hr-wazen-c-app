import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';

part 'tasks_state.freezed.dart';

@freezed
class TasksState with _$TasksState {
  const factory TasksState.initial() = _Initial;
  const factory TasksState.openTask() = _OpenTask;

  const factory TasksState.loading() = _Loading;
  //   void onDateSelected(DateTime date) {
  const factory TasksState.onDateSelected(DateTime date) = _OnDateSelected;

  const factory TasksState.emptyList() = _EmptyList;
  const factory TasksState.loadTasksList(List<TaskModel> tasks) =
      _LoadTasksList;

  const factory TasksState.error(AppExceptions error) = _Error;
}
