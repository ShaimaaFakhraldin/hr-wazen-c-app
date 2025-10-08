import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';

part 'tasks_state.freezed.dart';

@freezed
class TasksState with _$TasksState {
  const factory TasksState.initial() = _Initial;

  const factory TasksState.taskOpened() = _TaskOpened;

  const factory TasksState.tasksLoading() = _TasksLoading;

  const factory TasksState.dateSelected(DateTime date) = _DateSelected;

  const factory TasksState.tasksEmpty() = _TasksEmpty;

  const factory TasksState.tasksLoaded(List<TaskModel> tasks) = _TasksLoaded;

  const factory TasksState.tasksDayLoaded(List<TaskModel> tasks) =
      _TasksDayLoaded;

  const factory TasksState.commentsLoading() = _CommentsLoading;

  const factory TasksState.commentsError(AppExceptions error) = _CommentsError;

  const factory TasksState.commentsLoaded(List<CommentModel> comments) =
      _CommentsLoaded;

  const factory TasksState.commentAdded(CommentModel comment) = _CommentAdded;

  const factory TasksState.commentUpdated(CommentModel comment) =
      _CommentUpdated;

  const factory TasksState.commentDeleted(CommentModel comment) =
      _CommentDeleted;

  const factory TasksState.replyDeleted() = _ReplyDeleted;

  const factory TasksState.replyEdited() = _ReplyEdited;

  const factory TasksState.commentReplied(CommentModel comment) =
      _CommentReplied;

  const factory TasksState.commentsEmpty() = _CommentsEmpty;

  const factory TasksState.updatesLoading() = _UpdatesLoading;

  const factory TasksState.updatesLoaded(List<ActivitiesModel> updates) =
      _UpdatesLoaded;

  const factory TasksState.updateError(AppExceptions error) = _UpdateError;

  const factory TasksState.updatesEmpty() = _UpdatesEmpty;

  const factory TasksState.attachmentsError(AppExceptions error) =
      _AttachmentsError;

  const factory TasksState.attachmentsLoading() = _AttachmentsLoading;

  const factory TasksState.attachmentsLoaded(
    List<AttachmentModel> attachments,
  ) = _LoadAttachmentsList;

  const factory TasksState.attachmentsEmpty() = _AattachmentsEmpty;

  const factory TasksState.error(AppExceptions error) = _Error;

  const factory TasksState.taskStatusUpdateError(AppExceptions error) =
      _TaskStatusUpdateError;

  const factory TasksState.taskStatusUpdating() = _TaskStatusUpdating;

  const factory TasksState.taskStatusUpdated(TaskModel taskModel) =
      _TaskStatusUpdated;

  const factory TasksState.selectedTaskChanged(TaskModel taskModel) =
      _SelectedTaskChanged;
}
