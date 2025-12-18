import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/add_general_alert_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/repository/owner_timeline_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class AddGeneralAlertUseCase {
  const AddGeneralAlertUseCase(this._ownerTimelineRepository);

  final OwnerTimelineRepository _ownerTimelineRepository;

  Future<Either<AppExceptions, GeneralApiResponseEntity>> execute(
      AddGeneralAlertModel addGeneralModel
      ) {
    return _ownerTimelineRepository.addGeneralAlert(addGeneralModel);
  }
}