import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/domain/use_cases/get_tasks_list_use_case.dart';
import 'package:hr_wazen/features/tasks/domain/use_cases/update_task_status_use_case.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:injectable/injectable.dart';

@injectable
class TasksCubit extends Cubit<TasksState> {
  TasksCubit(this.getTasksListUseCase, this.updateTaskStatusUseCase)
    : super(const TasksState.initial());
  final GetTasksListUseCase getTasksListUseCase;
  final UpdateTaskStatusUseCase updateTaskStatusUseCase;

  List<TaskModel> tasksDay = [];
  List<TaskModel> allTasks = [];
  DateTime selectedDate = DateTime.now();
  late TaskModel selectedTask;

  /// Handle date selection
  Future<void> onDateSelected(DateTime date, {bool withLoading = false}) async {
    selectedDate = date;
    if (withLoading) {
      emit(const TasksState.tasksLoading());
      await loadTasksForSelectedDate(withLoading);
    } else {
      filterTasksForSelectedDate(date, allTasks);
    }

    emit(TasksState.dateSelected(selectedDate));
  }

  Future<void> onSelectedTask(TaskModel task) async {
    selectedTask = task;
    emit(TasksState.selectedTaskChanged(task));
  }

  void updateTask(TaskModel updatedTask, List<TaskModel> list) {
    final index = list.indexWhere((task) => task.id == updatedTask.id);
    if (index != -1) {
      list[index] = updatedTask;
    }
    allTasks = [];
    allTasks = list;
    emit(TasksState.tasksLoaded(allTasks));
    filterTasksForSelectedDate(selectedDate, allTasks);
  }

  void filterTasksForSelectedDate(DateTime date, List<TaskModel> list) {
    final filteredList = list
        .where(
          (task) =>
              DateTime(
                DateTime.parse(task.startDate).year,
                DateTime.parse(task.startDate).month,
                DateTime.parse(task.startDate).day,
              ) ==
              DateTime(date.year, date.month, date.day),
        )
        .toList();
    tasksDay = filteredList;
    emit(TasksState.tasksDayLoaded(tasksDay));
  }

  /// Load tasks for the selected date
  Future<void> loadTasksForSelectedDate(bool withLoading) async {
    final response = await getTasksListUseCase.execute(true, true);
    await response.fold(
      (failure) {
        emit(TasksState.error(failure));
      },
      (success) async {
        if (success.data != null && success.data!.isNotEmpty) {
          allTasks = [];
          allTasks = success.data!;
          emit(TasksState.tasksDayLoaded(success.data!));
        } else {
          emit(const TasksState.tasksEmpty());
        }
      },
    );
  }

  /// Load tasks for the selected date
  Future<void> updateTaskStatus(
    TaskFormRequestModel request,
  ) async {
    emit(const TasksState.taskStatusUpdating());
    final response = await updateTaskStatusUseCase.execute(request);
    await response.fold(
      (failure) {
        emit(TasksState.taskStatusUpdateError(failure));
      },
      (success) async {
        if (success.data != null) {
          updateTask(success.data!, allTasks);
          emit(TasksState.taskStatusUpdated(success.data!));
        } else {
          emit(
            TasksState.taskStatusUpdateError(
              AppExceptions(message: 'something wrong'),
            ),
          );
        }
      },
    );
  }

  @override
  void emit(TasksState state) {
    if (isClosed) return;
    super.emit(state);
  }
}
