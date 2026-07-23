
import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/projects/projects.dart';
import 'package:hr_wazen/features/tasks/data/models/task_model.dart';

abstract class ProjectsRepository {


  Future<Either<AppExceptions, TasksCountModel>> getTasksCount();
  Future<Either<AppExceptions, ApiResponse<List<TaskModel>>>> getOwnerTasks();
  Future<Either<AppExceptions, ApiResponse<List<TaskModel>>>>
  getOwnerTasksByDate(String date, String stage);
  Future<Either<AppExceptions, TasksCountModel>> getTasksSummary(String month);
  Future<Either<AppExceptions, ApiResponse<TaskModel>>> getTaskDetails(int id);

}
