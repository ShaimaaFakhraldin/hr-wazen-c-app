import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetTasksListUseCase {
  GetTasksListUseCase(this._repository);

  final TasksRepository _repository;

  Future<Either<AppExceptions, ApiResponse<List<TaskModel>>>> execute(
    bool withComments,
    bool withFiles,
  ) {
    return _repository.getTasksList(
      withComments,
      withFiles,
    );
  }
}
