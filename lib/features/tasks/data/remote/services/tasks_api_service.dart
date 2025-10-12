import 'package:dio/dio.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/data/models/activities_model.dart';
import 'package:hr_wazen/features/tasks/data/models/add_comment_form.dart';
import 'package:hr_wazen/features/tasks/data/models/comment_replay_model.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'tasks_api_service.g.dart';

@RestApi()
@injectable
abstract class TasksApiService {
  @factoryMethod
  factory TasksApiService(Dio dio) = _TasksApiService;

  @GET(TasksEndpoints.list)
  Future<ApiResponse<List<TaskModel>>> getTasksList(
    @Query('with_comments') bool withComments,
    @Query('with_files') bool withFiles,
  );

  @POST(TasksEndpoints.update)
  Future<ApiResponse<TaskModel>> updateTaskInfo(
    @Body() TaskFormRequestModel request,
  );

  @POST(TasksEndpoints.updateStatus)
  Future<ApiResponse<TaskModel>> updateTaskStatus(
    @Body() TaskFormRequestModel request,
  );

  @GET(TasksEndpoints.commentsList)
  Future<ApiResponse<List<CommentModel>>> getCommentsList(
    @Query('task_id') String taskId,
  );

  @GET(TasksEndpoints.getUpdates)
  Future<ApiResponse<List<ActivitiesModel>>> getUpdatesList(
    @Query('task_id') String taskId,
  );

  @GET(TasksEndpoints.getFile)
  Future<ApiResponse<List<AttachmentModel>>> getFileList(
    @Query('attachable_id') String attachableId,
    @Query('attachable_type') String attachableType,
  );

  @POST(TasksEndpoints.addComment)
  Future<ApiResponse<CommentModel>> addComment(
    @Body() TaskFormRequestModel addCommentForm,
  );

  @POST(TasksEndpoints.replyComment)
  Future<ApiResponse<CommentReplayModel>> replyComment(
    @Body() TaskFormRequestModel addCommentForm,
  );

  @POST(TasksEndpoints.updateComment)
  Future<ApiResponse<CommentModel>> updateComment(
    @Body() TaskFormRequestModel addCommentForm,
  );

  @POST(TasksEndpoints.deleteComment)
  Future<ApiResponse<dynamic>> deleteComment(
    @Body() TaskFormRequestModel addCommentForm,
  );
}
