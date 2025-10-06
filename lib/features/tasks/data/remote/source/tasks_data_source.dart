import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/data/models/add_comment_form.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';

abstract class TasksDataSource {
  Future<ApiResponse<List<TaskModel>>> getTasksList(
    bool withComments,
    bool withFiles,
  );

  Future<ApiResponse<TaskModel>> updateTaskStatus(
    TaskFormRequestModel request,
  );

  Future<ApiResponse<List<CommentModel>>> getCommentsList(
    String taskId,
  );

  Future<ApiResponse<CommentModel>> addComment(
    AddCommentForm addCommentForm,
  );

  Future<ApiResponse<CommentModel>> updateComment(
    AddCommentForm addCommentForm,
  );

  Future<ApiResponse<dynamic>> deleteComment(
    AddCommentForm addCommentForm,
  );
}
