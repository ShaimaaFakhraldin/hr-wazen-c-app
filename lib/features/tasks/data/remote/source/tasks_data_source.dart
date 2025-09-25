import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';

abstract class TasksDataSource {
  Future<ApiResponse<List<TaskModel>>> getTasksList();
}
