import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_notification/data/repository/owner_notification_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class MarkOwnerNotificationAsSeenUseCase {
  const MarkOwnerNotificationAsSeenUseCase(this._repository);

  final OwnerNotificationRepository _repository;

  Future<Either<AppExceptions, ApiResponse<dynamic>>> execute(String id) {
    return _repository.markAsSeen(id);
  }
}
