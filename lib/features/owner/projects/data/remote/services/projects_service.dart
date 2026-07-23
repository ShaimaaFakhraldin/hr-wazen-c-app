


import 'package:dio/dio.dart';
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/features/owner/projects/projects.dart';
import 'package:hr_wazen/features/tasks/data/models/task_model.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'projects_service.g.dart';

@RestApi()
@injectable
abstract class ProjectsService {
  @factoryMethod
  factory ProjectsService(Dio dio) = _ProjectsService;

  @GET(ProjectsEndpoints.getTasksCount)
  Future<TasksCountModel> getTasksCount( );

  @GET(ProjectsEndpoints.getOwnerTasks)
  Future<ApiResponse<List<TaskModel>>> getOwnerTasks( );

  @GET(ProjectsEndpoints.getOwnerTasks)
  Future<ApiResponse<List<TaskModel>>> getOwnerTasksByDate(
      @Query('date')  String date,
      @Query('stage') String stage,
      );

  @GET(ProjectsEndpoints.getTasksSummary)
  Future<TasksCountModel> getTasksSummary(
      @Query('month') String month,
      );

  @GET(ProjectsEndpoints.getTaskDetails)
  Future<ApiResponse<TaskModel>> getTaskDetails(
      @Path('id') int id,
      );
}
