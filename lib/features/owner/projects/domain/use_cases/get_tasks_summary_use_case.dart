import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/projects/projects.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetTasksSummaryUseCase {
  const GetTasksSummaryUseCase(this._projectsRepository);

  final ProjectsRepository _projectsRepository;

  Future<Either<AppExceptions, TasksCountModel>> execute(
      String month,
      ) {
    return _projectsRepository.getTasksSummary(month);
  }
}