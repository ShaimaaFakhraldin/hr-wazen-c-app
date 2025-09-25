import 'package:dio/dio.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'tasks_api_service.g.dart';

@RestApi()
@injectable
abstract class TasksApiService {
  @factoryMethod
  factory TasksApiService(Dio dio) = _TasksApiService;

  @GET(TasksEndpoints.getTasks)
  Future<ApiResponse<List<TaskModel>>> getTasksList();
}
