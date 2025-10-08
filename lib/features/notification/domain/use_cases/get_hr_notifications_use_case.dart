import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/features/notification/data/models/notification_model.dart';
import 'package:hr_wazen/features/notification/data/repository/notification_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:hr_wazen/core/core.dart';

@injectable
class GetHrNotificationsUseCase {
  const GetHrNotificationsUseCase(this._repository);

  final NotificationRepository _repository;

  Future<Either<AppExceptions, ApiResponse<List<NotificationModel>>>>
  execute() {
    return _repository.getHrNotifications();
  }
}
