
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/features/owner/projects/projects.dart';
import 'package:hr_wazen/features/tasks/data/models/task_model.dart';
import 'package:injectable/injectable.dart';
@Injectable(as: ProjectsSource)
class ProjectsSourceImpl implements ProjectsSource {
  ProjectsSourceImpl(this._projectsService);

  final ProjectsService _projectsService;

  @override
  Future<TasksCountModel> getTasksCount() {
    return _projectsService.getTasksCount();
  }

  @override
  Future<ApiResponse<List<TaskModel>>> getOwnerTasks() {
    return _projectsService.getOwnerTasks();
  }
  @override
  Future<ApiResponse<List<TaskModel>>> getOwnerTasksByDate(String date,
      String stage) {
    return _projectsService.getOwnerTasksByDate(date,stage);
  }
  @override
  Future<TasksCountModel> getTasksSummary(String month) {
    return _projectsService.getTasksSummary(month);
  }

  @override
  Future<ApiResponse<TaskModel>> getTaskDetails(int id) {
    return _projectsService.getTaskDetails(id);
  }
}
