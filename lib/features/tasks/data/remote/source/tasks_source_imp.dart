import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: TasksDataSource)
class TasksSourceImp implements TasksDataSource {
  const TasksSourceImp(this._tasksApiService);

  final TasksApiService _tasksApiService;

  @override
  Future<ApiResponse<List<TaskModel>>> getTasksList() {
    return _tasksApiService.getTasksList();
  }
}
