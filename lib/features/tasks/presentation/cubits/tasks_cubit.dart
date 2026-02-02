import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_constants.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/data/models/comment_replay_model.dart';
import 'package:hr_wazen/features/tasks/domain/use_cases/add_comment_use_case.dart';
import 'package:hr_wazen/features/tasks/domain/use_cases/add_replay_comment_use_case.dart';
import 'package:hr_wazen/features/tasks/domain/use_cases/delete_comment_use_case.dart';
import 'package:hr_wazen/features/tasks/domain/use_cases/edite_comment_use_case.dart';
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
      this.addCommentUseCase,
      this.replayCommentUseCase,
      this.deleteCommentUseCase,
      this.editeCommentUseCase,
    this.localStorage,
  ) : super(const TasksState.initial());

  final GetTasksListUseCase getTasksListUseCase;
  final GetFileListUseCase getFileListUseCase;
  final GetCommentsListUseCase getCommentsListUseCase;
  final GetUpdateListUseCase getUpdateListUseCase;
  final UpdateTaskStatusUseCase updateTaskStatusUseCase;
  final UpdateTaskInfoUseCase updateTaskInfoUseCase;
  final AddCommentUseCase addCommentUseCase;
  final AddReplayCommentUseCase replayCommentUseCase;
  final DeleteCommentUseCase deleteCommentUseCase;
  final EditeCommentUseCase editeCommentUseCase;
  final LocalStorage localStorage;

  List<TaskModel> _allTasks = [];
  List<CommentModel> _allComments = [];
  List<AttachmentModel> _allAttachments = [];
  List<ActivitiesModel> _allActivities = [];
  DateTime _selectedDate = DateTime.now();
  late TaskModel _selectedTask;

  List<TaskModel> get tasksDay =>
      _allTasks.where((task) {
        final startDateStr = task.startDate.trim();

        // Skip if startDate is null or empty
        if (startDateStr.isEmpty) return false;

        try {
          final parsedDate = DateTime.parse(
            startDateStr.toFormattedDate(AppConstants.serverDateFormatPattern),
          );

          // Compare only year, month, and day
          final taskDate = DateTime(
              parsedDate.year, parsedDate.month, parsedDate.day);
          final selectedDate = DateTime(
              _selectedDate.year, _selectedDate.month, _selectedDate.day);

          return taskDate == selectedDate;
        } catch (e) {
          // Skip if parsing fails (invalid format)
          return false;
        }
      }).toList();


  List<TaskModel> get allTasks => _allTasks;

  List<CommentModel> get allComments => _allComments;

  List<AttachmentModel> get allAttachments => _allAttachments;

  List<ActivitiesModel> get allActivities => _allActivities;

  DateTime get selectedDate => _selectedDate;

  TaskModel get selectedTask => _selectedTask;

  /// Handle date selection
  Future<void> onDateSelected(DateTime date, {bool withLoading = false}) async {
    _selectedDate = date;
    emit(TasksState.dateSelected(_selectedDate));

    if (withLoading) {
      emit(const TasksState.tasksLoading());
      await _loadAndFilterTasks();
    } else {
      emit(
        TasksState.tasksDayLoaded(tasksDay),
      ); // Re-filter and emit based on new date
    }
  }

  Future<void> onSelectedTask(TaskModel task) async {
    _selectedTask = task;
    emit(TasksState.selectedTaskChanged(task));
  }

  void updateTask(TaskModel updatedTask, List<TaskModel> list) {
    onSelectedTask(updatedTask);
    final index = list.indexWhere((task) => task.id == updatedTask.id);
    if (index != -1) {
      list[index] = updatedTask;
    }
    _allTasks = List.from(list); // Ensure immutability or proper update
    emit(TasksState.tasksLoaded(_allTasks));
    emit(
      TasksState.tasksDayLoaded(tasksDay),
    ); // Re-filter for the selected date
  }

  Future<void> _loadAndFilterTasks() async {
    final response = await getTasksListUseCase.execute(true, true);
    await response.fold(
      (failure) {
        emit(TasksState.error(failure));
      },
      (success) async {
        if (success.data != null && success.data!.isNotEmpty) {
          _allTasks = success.data!;
          emit(TasksState.tasksLoaded(_allTasks));
          emit(
            TasksState.tasksDayLoaded(tasksDay),
          ); // Filter for the selected date
        } else {
          _allTasks = [];
          emit(const TasksState.tasksEmpty());
        }
      },
    );
  }

  /// Load tasks list (e.g., on initial screen load)
  Future<void> loadTasksList() async {
    emit(const TasksState.tasksLoading()); // Indicate loading state
    await _loadAndFilterTasks();
  }

  /// Load comments list for a specific task
  Future<void> loadCommentsList(String taskId) async {
    emit(const TasksState.commentsLoading());
    final response = await getCommentsListUseCase.execute(taskId);
    await response.fold(
      (failure) {
        emit(TasksState.commentsError(failure));
      },
      (success) async {
        if (success.data != null && success.data!.isNotEmpty) {
          _allComments = success.data!;
          print('AllComment:$_allComments');
          emit(TasksState.commentsLoaded(_allComments));
        } else {
          _allComments = [];
          emit(const TasksState.commentsEmpty());
        }
      },
    );
  }

  /// Update task data (status or info)
  Future<void> updateTaskData(
    TaskFormRequestModel request, {
    bool isUpdateTaskInfo = true,
        DateTime? startDate,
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
        if (startDate != null) {
          _selectedDate = startDate;
          emit(TasksState.dateSelected(_selectedDate));
        }
        if (success.data != null) {
          if (updateSelectedTask) {
            await onSelectedTask(success.data!); // Update selected task
          }
          updateTask(success.data!, _allTasks); // Update in allTasks list
          emit(TasksState.taskStatusUpdated(success.data!));
        } else {
          emit(
            TasksState.taskStatusUpdateError(

              AppExceptions(message: success.message),
            ),
          );;
        }
      },
    );
  }

  //--------------
  //  Comments
  //--------------

  Future<void> onAddReplayComment(TaskFormRequestModel request) async {
    emit(const TasksState.commentUpdating());
    try {
      final response = await replayCommentUseCase.execute(request);
      await response.fold(
            (failure) {
          emit(TasksState.commentsError(failure));
        },
            (success) async {
          if (success.data != null) {
            // find the parent comment
            final newComment = allComments.firstWhere(
                  (c) => c.id == request.commentId,
            );

            // ✅ Create a mutable copy of replies list
            final replies =
            List<CommentReplayModel>.from(
              newComment.replies ?? [],
            )
            // ✅ Add the new reply safely
              ..add(
                CommentReplayModel(
                  createdAt: success.data!.createdAt,
                  mentions: success.data!.mentions,
                  commentId: success.data!.commentId,
                  comment: success.data!.comment,
                  id: success.data!.id,
                  auther: CommentReplayAutherModel.fromJson(
                    success.data!.auther?.toJson() ?? {},
                  ),
                ),
              );

            // ✅ Update parent comment with new replies list
            final index = allComments.indexWhere(
                  (task) => task.id == request.commentId,
            );

            allComments[index] = newComment.copyWith(replies: replies);

            emit(TasksState.commentReplied(success.data!));

            await _updateCommentsList(request, allComments);
          } else {
            emit(
              TasksState.commentsError(
                AppExceptions(message: 'Something went wrong'),
              ),
            );
          }
        },
      );
    } catch (e) {
      emit(
        TasksState.commentsError(
          AppExceptions(message: e.toString()),
        ),
      );
    }
  }

  Future<void> _updateCommentsList(TaskFormRequestModel request,
      List<CommentModel> list,) async {
    emit(TasksState.commentsLoaded(list));

    final index = _allTasks.indexWhere(
          (task) => task.id == request.taskId,
    );
    if (index != -1) {
      final taskModel = _allTasks[index].copyWith(
        comments: _allComments,
      ); // Assuming copyWith for TaskModel
      await onSelectedTask(taskModel);
      updateTask(taskModel, _allTasks);
      emit(TasksState.taskStatusUpdated(taskModel));
    }
  }

  /// Add a new comment or reply to a comment
  Future<void> onAddNewComment(TaskFormRequestModel request) async {
    emit(const TasksState.commentUpdating());
    final response = await addCommentUseCase.execute(request);
    await response.fold(
          (failure) {
        emit(TasksState.commentsError(failure));
      },
          (success) async {
        if (success.data != null) {
          emit(TasksState.commentUpdated(success.data!));
          _allComments.insert(0, success.data!);
          _allComments = List.from(_allComments); // Ensure immutability
          await _updateCommentsList(request, _allComments);
        } else {
          emit(
            TasksState.commentsError(
              AppExceptions(message: 'something wrong'),
            ),
          );
        }
      },
    );
  }

  /// Add a new comment or reply to a comment
  Future<void> onEditeComment(TaskFormRequestModel request) async {
    emit(const TasksState.commentUpdating());
    final response = await editeCommentUseCase.execute(request);
    await response.fold(
          (failure) {
        emit(TasksState.commentsError(failure));
      },
          (success) async {
        if (success.data != null) {
          emit(TasksState.commentUpdated(success.data!));
          final index = allComments.indexWhere(
                (task) => task.id == request.commentId,
          );
          allComments[index] = success.data!;
          await _updateCommentsList(request, allComments);
        } else {
          emit(
            TasksState.commentsError(
              AppExceptions(message: 'something wrong'),
            ),
          );
        }
      },
    );
  }

  Future<void> onDeleteComment(TaskFormRequestModel request) async {
    emit(const TasksState.commentUpdating());
    final response = await deleteCommentUseCase.execute(request);
    await response.fold(
          (failure) {
        emit(TasksState.commentsError(failure));
      },
          (success) async {
        emit(const TasksState.commentUpdated(CommentModel()));
        _allComments.removeWhere((item) => item.id == request.commentId);
        _allComments = List.from(_allComments); // Ensure immutability
        await _updateCommentsList(request, _allComments);
      },
    );
  }

  /// Load loadActivitiesList  for a specific task
  Future<void> loadActivitiesList(String taskId) async {
    emit(const TasksState.activitiesListLoading());
    final response = await getUpdateListUseCase.execute(taskId);
    await response.fold(
          (failure) {
        emit(TasksState.activitiesListError(failure));
      },
          (success) async {
        if (success.data != null && success.data!.isNotEmpty) {
          _allActivities = success.data!;
          emit(TasksState.activitiesListLoaded(_allActivities));
        } else {
          _allActivities = [];
          emit(
            TasksState.activitiesListError(
              AppExceptions(message: 'something wrong'),
            ),
          );
        }
      },
    );
  }

  /// Load attachments list for a specific attachable entity
  Future<void> loadAttachmentsList(String attachableId,
      String attachableType,) async {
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
          _allAttachments = success.data!;
          emit(TasksState.attachmentsLoaded(_allAttachments));
        } else {
          _allAttachments = [];
          emit(const TasksState.attachmentsEmpty());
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
