import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/login/data/models/login_model.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:injectable/injectable.dart';

@injectable
class TasksCubit extends Cubit<TasksState> {
  TasksCubit(
    this.getTasksListUseCase,
    this.updateTaskStatusUseCase,
    this.updateTaskInfoUseCase,
    this.getCommentsListUseCase,
    this.getFileListUseCase,
    this.getUpdateListUseCase,
    this.localStorage,
  ) : super(const TasksState.initial());
  final GetTasksListUseCase getTasksListUseCase;
  final GetFileListUseCase getFileListUseCase;
  final GetCommentsListUseCase getCommentsListUseCase;
  final GetUpdateListUseCase getUpdateListUseCase;
  final UpdateTaskStatusUseCase updateTaskStatusUseCase;
  final UpdateTaskInfoUseCase updateTaskInfoUseCase;
  final LocalStorage localStorage;

  List<TaskModel> tasksDay = [];
  List<TaskModel> allTasks = [];
  List<CommentModel> allComments = [];
  List<AttachmentModel> allAttachments = [];
  List<ActivitiesModel> allActivities = [];
  DateTime selectedDate = DateTime.now();
  late TaskModel selectedTask;
  late UserModel userModel;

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

  Future<void> currentUserModel() async {
    final jsonString = await localStorage.get(StorageKeys.currentUser);
    if (jsonString != null) {
      final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
      userModel = UserModel.fromJson(jsonMap);
    } else {
      userModel = UserModel.fromJson({});
    }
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
  Future<void> loadTasksList() async {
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
  Future<void> loadCommentsList(
    String taskId,
  ) async {
    emit(const TasksState.commentsLoading());
    final response = await getCommentsListUseCase.execute(
      taskId,
    );
    await response.fold(
      (failure) {
        emit(TasksState.commentsError(failure));
      },
      (success) async {
        if (success.data != null && success.data!.isNotEmpty) {
          allComments = [];
          allComments = success.data!;
          emit(TasksState.commentsLoaded(success.data!));
        } else {
          emit(const TasksState.commentsEmpty());
        }
      },
    );
  }

  /// Load tasks for the selected date
  Future<void> loadAttachmentsList(
    String attachableId,
    String attachableType,
  ) async {
    emit(const TasksState.attachmentsLoading());
    final response = await getFileListUseCase.execute(
      attachableId,
      attachableType,
    );
    await response.fold(
      (failure) {
        emit(TasksState.attachmentsError(failure));
      },
      (success) async {
        if (success.data != null && success.data!.isNotEmpty) {
          allAttachments = [];
          allAttachments = success.data!;
          emit(TasksState.attachmentsLoaded(success.data!));
        } else {
          emit(const TasksState.attachmentsEmpty());
        }
      },
    );
  }

  /// Load tasks for the selected date
  Future<void> loadUpdatesList(
    String taskId,
  ) async {
    emit(const TasksState.updatesLoading());
    final response = await getUpdateListUseCase.execute(taskId);
    await response.fold(
      (failure) {
        emit(TasksState.updateError(failure));
      },
      (success) async {
        if (success.data != null && success.data!.isNotEmpty) {
          allActivities = [];
          allActivities = success.data!;
          emit(TasksState.updatesLoaded(success.data!));
        } else {
          emit(const TasksState.updatesEmpty());
        }
      },
    );
  }

  /// Load tasks for the selected date
  Future<void> updateTaskData(
    TaskFormRequestModel request, {
    bool isUpdateTaskInfo = true,
    bool updateSelectedTask = true,
  }) async {
    emit(const TasksState.taskStatusUpdating());
    final response = isUpdateTaskInfo
        ? await updateTaskInfoUseCase.execute(request)
        : await updateTaskStatusUseCase.execute(request);
    await response.fold(
      (failure) {
        emit(TasksState.taskStatusUpdateError(failure));
      },
      (success) async {
        if (success.data != null) {
          if (updateSelectedTask) {
            await onSelectedTask(
              success.data!,
            );
          }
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
