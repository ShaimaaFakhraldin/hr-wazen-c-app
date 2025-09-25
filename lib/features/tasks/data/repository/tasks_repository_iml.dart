import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: TasksRepository)
class TasksRepositoryIml implements TasksRepository {
  const TasksRepositoryIml(this._dataSource);

  final TasksDataSource _dataSource;

  @override
  Future<Either<AppExceptions, ApiResponse<List<TaskModel>>>>
  getTasksList() async {
    try {
      final response = await _dataSource.getTasksList();
      return Right(response);
    } catch (e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }
}
