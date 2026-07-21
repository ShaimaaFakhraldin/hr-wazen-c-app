import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_notification/data/models/owner_notification_model.dart';
import 'package:hr_wazen/features/owner/owner_notification/data/repository/owner_notification_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetOwnerNotificationsUseCase {
  const GetOwnerNotificationsUseCase(this._repository);

  final OwnerNotificationRepository _repository;

  Future<Either<AppExceptions, ApiResponse<List<OwnerNotificationModel>>>>
  execute() {
    return _repository.getOwnerNotifications();
  }
}
