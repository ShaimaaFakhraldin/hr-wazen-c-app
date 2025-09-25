import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';

part 'tasks_state.freezed.dart';

@freezed
class TasksState with _$TasksState {
  const factory TasksState.initial() = _Initial;
  const factory TasksState.openTask() = _OpenTask;

  const factory TasksState.loadingList() = _LoadingList;
  const factory TasksState.onDateSelectedChange(DateTime date) =
      _OnDateSelectedChange;

  const factory TasksState.emptyList() = _EmptyList;
  const factory TasksState.loadTasksList(List<TaskModel> tasks) =
      _LoadTasksList;

  const factory TasksState.loadTasksDayList(List<TaskModel> tasks) =
      _LoadTasksDayList;

  const factory TasksState.loadCommentsList(List<CommentModel> comments) =
      _LoadCommentsList;
  const factory TasksState.onAddNewComment(CommentModel comment) =
      _OnAddNewComment;
  const factory TasksState.onUpdateComment(CommentModel comment) =
      _OnUpdateComment;

  const factory TasksState.onDeleteComment(CommentModel comment) =
      _OnDeleteComment;
  const factory TasksState.onDeleteReplay() = _OnDeleteReplay;
  const factory TasksState.onEditReplay() = _OnEditReplay;
  const factory TasksState.onReplyComment(CommentModel comment) =
      _OnReplyComment;
  const factory TasksState.emptyCommentsList() = _EmptyCommentsList;

  const factory TasksState.loadUpdatesList(List<UpdateModel> updates) =
      _LadUpdatesList;
  const factory TasksState.emptyUpdatesList() = _EmptyUpdatesList;

  const factory TasksState.loadAttachmentsList(
    List<AttachmentModel> attachments,
  ) = _LoadAttachmentsList;
  const factory TasksState.emptyAttachmentsList() = _EmptyAttachmentsList;

  const factory TasksState.error(AppExceptions error) = _Error;
}
