
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/features/owner/projects/projects.dart';
import 'package:hr_wazen/features/tasks/data/models/task_model.dart';

abstract class ProjectsSource {
  Future<TasksCountModel> getTasksCount();
  Future<ApiResponse<List<TaskModel>>> getOwnerTasks(
      );
  Future<ApiResponse<List<TaskModel>>> getOwnerTasksByDate(
      String date, String stage  );
  Future<TasksCountModel> getTasksSummary(
      String month);
  Future<ApiResponse<TaskModel>> getTaskDetails(int id);
}