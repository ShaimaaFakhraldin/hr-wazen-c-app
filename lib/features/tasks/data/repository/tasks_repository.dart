import 'package:hr_wazen/core/core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/features/tasks/data/models/task_model.dart';

abstract class TasksRepository {
  Future<Either<AppExceptions, ApiResponse<List<TaskModel>>>> getTasksList();
}
