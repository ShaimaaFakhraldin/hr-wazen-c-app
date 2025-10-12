import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/data/models/activities_model.dart';
import 'package:hr_wazen/features/tasks/data/models/add_comment_form.dart';
import 'package:hr_wazen/features/tasks/data/models/comment_replay_model.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: TasksRepository)
class TasksRepositoryImpl implements TasksRepository {
  const TasksRepositoryImpl(this._dataSource);

  final TasksDataSource _dataSource;

  // ───── Tasks ─────
  @override
  Future<Either<AppExceptions, ApiResponse<List<TaskModel>>>> getTasksList(
    bool withComments,
    bool withFiles,
  ) async {
    try {
      final response = await _dataSource.getTasksList(withComments, withFiles);
      return Right(response);
    } catch (e) {
      return Left(AppExceptions(message: e.toString()));
    }
  }

  @override
  Future<Either<AppExceptions, ApiResponse<TaskModel>>> updateTaskStatus(
    TaskFormRequestModel request,
  ) async {
    try {
      final response = await _dataSource.updateTaskStatus(request);
      return Right(response);
    } catch (e) {
      return Left(AppExceptions(message: e.toString()));
    }
  }

  @override
  Future<Either<AppExceptions, ApiResponse<TaskModel>>> updateTaskInfo(
    TaskFormRequestModel request,
  ) async {
    try {
      final response = await _dataSource.updateTaskInfo(request);
      return Right(response);
    } catch (e) {
      return Left(AppExceptions(message: e.toString()));
    }
  }

  // ───── Comments ─────
  @override
  Future<Either<AppExceptions, ApiResponse<List<CommentModel>>>>
  getCommentsList(
    String taskId,
  ) async {
    try {
      final response = await _dataSource.getCommentsList(taskId);
      return Right(response);
    } catch (e) {
      return Left(AppExceptions(message: e.toString()));
    }
  }

  @override
  Future<Either<AppExceptions, ApiResponse<List<ActivitiesModel>>>>
  getUpdatesList(
    String taskId,
  ) async {
    try {
      final response = await _dataSource.getUpdatesList(taskId);
      return Right(response);
    } catch (e) {
      return Left(AppExceptions(message: e.toString()));
    }
  }

  @override
  Future<Either<AppExceptions, ApiResponse<List<AttachmentModel>>>> getFileList(
    String attachableId,
    String attachableType,
  ) async {
    try {
      final response = await _dataSource.getFileList(
        attachableId,
        attachableType,
      );
      return Right(response);
    } catch (e) {
      return Left(AppExceptions(message: e.toString()));
    }
  }

  @override
  Future<Either<AppExceptions, ApiResponse<CommentModel>>> addComment(
    TaskFormRequestModel addCommentForm,
  ) async {
    try {
      final response = await _dataSource.addComment(addCommentForm);
      return Right(response);
    } catch (e) {
      return Left(AppExceptions(message: e.toString()));
    }
  }

  @override
  Future<Either<AppExceptions, ApiResponse<CommentReplayModel>>> replyComment(
    TaskFormRequestModel addCommentForm,
  ) async {
    try {
      final response = await _dataSource.replyComment(addCommentForm);
      return Right(response);
    } catch (e) {
      return Left(AppExceptions(message: e.toString()));
    }
  }

  @override
  Future<Either<AppExceptions, ApiResponse<CommentModel>>> updateComment(
    TaskFormRequestModel addCommentForm,
  ) async {
    try {
      final response = await _dataSource.updateComment(addCommentForm);
      return Right(response);
    } catch (e) {
      return Left(AppExceptions(message: e.toString()));
    }
  }

  @override
  Future<Either<AppExceptions, ApiResponse<dynamic>>> deleteComment(
    TaskFormRequestModel addCommentForm,
  ) async {
    try {
      final response = await _dataSource.deleteComment(addCommentForm);
      return Right(response);
    } catch (e) {
      return Left(AppExceptions(message: e.toString()));
    }
  }
}
