import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/add_task_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/add_task_response_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/repository/owner_timeline_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class AddTaskUseCase {
  const AddTaskUseCase(this._ownerTimelineRepository);

  final OwnerTimelineRepository _ownerTimelineRepository;

  Future<Either<AppExceptions, AddTaskResponseModel>> execute(
      AddTaskModel addTaskModel
      ) {
    return _ownerTimelineRepository.addTaskModel(addTaskModel);
  }
}