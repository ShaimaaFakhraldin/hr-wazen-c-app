import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/notification/data/repository/notification_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class SendFcmTokenUseCase {
  const SendFcmTokenUseCase(this._repository);

  final NotificationRepository _repository;

  Future<Either<AppExceptions, ApiResponse<dynamic>>> execute(String id) {
    return _repository.sendFcmTokenToBackend(id);
  }
}
