import 'package:hr_wazen/core/core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/features/tasks/data/models/activities_model.dart';
import 'package:hr_wazen/features/tasks/data/models/add_comment_form.dart';
import 'package:hr_wazen/features/tasks/data/models/comment_replay_model.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';

/// Repository interface for Tasks domain
/// Wraps [TasksDataSource] and returns results as Either<AppExceptions, ApiResponse<T>>
abstract class TasksRepository {
  // ───── Tasks ─────
  Future<Either<AppExceptions, ApiResponse<List<TaskModel>>>> getTasksList(
    bool withComments,
    bool withFiles,
  );

  Future<Either<AppExceptions, ApiResponse<TaskModel>>> updateTaskStatus(
    TaskFormRequestModel request,
  );

  Future<Either<AppExceptions, ApiResponse<TaskModel>>> updateTaskInfo(
    TaskFormRequestModel request,
  );

  // ───── Comments ─────
  Future<Either<AppExceptions, ApiResponse<List<CommentModel>>>>
  getCommentsList(
    String taskId,
  );

  Future<Either<AppExceptions, ApiResponse<List<ActivitiesModel>>>>
  getUpdatesList(
    String taskId,
  );

  Future<Either<AppExceptions, ApiResponse<List<AttachmentModel>>>> getFileList(
    String attachableId,
    String attachableType,
  );

  Future<Either<AppExceptions, ApiResponse<CommentModel>>> addComment(
    TaskFormRequestModel addCommentForm,
  );

  Future<Either<AppExceptions, ApiResponse<CommentReplayModel>>> replyComment(
    TaskFormRequestModel addCommentForm,
  );

  Future<Either<AppExceptions, ApiResponse<CommentModel>>> updateComment(
    TaskFormRequestModel addCommentForm,
  );

  Future<Either<AppExceptions, ApiResponse<dynamic>>> deleteComment(
    TaskFormRequestModel addCommentForm,
  );
}
