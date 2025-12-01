import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/projects/projects.dart';
import 'package:hr_wazen/features/tasks/data/models/task_model.dart';
import 'package:injectable/injectable.dart';

@injectable
class OwnerTasksUseCase {
  const OwnerTasksUseCase(this._projectsRepository);

  final ProjectsRepository _projectsRepository;

  Future<Either<AppExceptions,  ApiResponse<List<TaskModel>>>>  execute(
      ) {
    return _projectsRepository.getOwnerTasks();
  }
}