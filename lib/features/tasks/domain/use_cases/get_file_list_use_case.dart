import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/tasks/data/models/activities_model.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetFileListUseCase {
  GetFileListUseCase(this._repository);

  final TasksRepository _repository;

  Future<Either<AppExceptions, ApiResponse<List<AttachmentModel>>>> execute(
    String attachableId,
    String attachableType,
  ) {
    return _repository.getFileList(attachableId, attachableType);
  }
}
