import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/get_general_alert_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/repository/owner_timeline_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

@injectable
class GetGeneralAlertUseCase {
  const GetGeneralAlertUseCase(this._ownerTimelineRepository);

  final OwnerTimelineRepository _ownerTimelineRepository;

  Future<Either<AppExceptions, GetGeneralAlertModel>> execute(
      ) {
    return _ownerTimelineRepository.getGeneralAlert();
  }
}