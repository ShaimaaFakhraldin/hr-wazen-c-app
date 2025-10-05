import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:injectable/injectable.dart';

@injectable
class UpdateTaskStatusUseCase {
  UpdateTaskStatusUseCase(this._repository);

  final TasksRepository _repository;

  Future<Either<AppExceptions, ApiResponse<TaskModel>>> execute(
    TaskFormRequestModel request,
  ) {
    return _repository.updateTaskStatus(request);
  }
}
