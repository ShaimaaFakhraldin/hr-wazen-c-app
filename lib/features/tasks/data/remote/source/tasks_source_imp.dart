import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/data/models/activities_model.dart';
import 'package:hr_wazen/features/tasks/data/models/add_comment_form.dart';
import 'package:hr_wazen/features/tasks/data/models/comment_replay_model.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: TasksDataSource)
class TasksSourceImp implements TasksDataSource {
  const TasksSourceImp(this._tasksApiService);

  final TasksApiService _tasksApiService;

  @override
  Future<ApiResponse<List<TaskModel>>> getTasksList(
    bool withComments,
    bool withFiles,
  ) {
    return _tasksApiService.getTasksList(withComments, withFiles);
  }

  @override
  Future<ApiResponse<TaskModel>> updateTaskStatus(
    TaskFormRequestModel request,
  ) {
    return _tasksApiService.updateTaskStatus(request);
  }

  @override
  Future<ApiResponse<TaskModel>> updateTaskInfo(
    TaskFormRequestModel request,
  ) {
    return _tasksApiService.updateTaskInfo(request);
  }

  @override
  Future<ApiResponse<CommentModel>> addComment(
      TaskFormRequestModel addCommentForm,) {
    return _tasksApiService.addComment(addCommentForm);
  }
  @override
  Future<ApiResponse<CommentReplayModel>> replyComment(
      TaskFormRequestModel addCommentForm,) {
    return _tasksApiService.replyComment(addCommentForm);
  }

  @override
  Future<ApiResponse<dynamic>> deleteComment(
      TaskFormRequestModel addCommentForm) {
    return _tasksApiService.deleteComment(addCommentForm);
  }

  @override
  Future<ApiResponse<List<CommentModel>>> getCommentsList(String taskId) {
    return _tasksApiService.getCommentsList(taskId);
  }

  @override
  Future<ApiResponse<List<AttachmentModel>>> getFileList(
    String attachableId,
    String attachableType,
  ) {
    return _tasksApiService.getFileList(attachableId, attachableType);
  }

  @override
  Future<ApiResponse<List<ActivitiesModel>>> getUpdatesList(String taskId) {
    return _tasksApiService.getUpdatesList(taskId);
  }

  @override
  Future<ApiResponse<CommentModel>> updateComment(
      TaskFormRequestModel addCommentForm,
  ) {
    return _tasksApiService.updateComment(addCommentForm);
  }
}
