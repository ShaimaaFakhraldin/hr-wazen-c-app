import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/add_project_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/project_response_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/repository/owner_timeline_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class CreateProjectUseCase {
  const CreateProjectUseCase(this._ownerTimelineRepository);

  final OwnerTimelineRepository _ownerTimelineRepository;

  Future<Either<AppExceptions, ProjectResponseModel>> execute(
      AddProjectModel addProjectModel
      ) {
    return _ownerTimelineRepository.createProject(addProjectModel);
  }
}