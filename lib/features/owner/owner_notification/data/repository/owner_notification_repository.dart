import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_notification/data/models/owner_notification_model.dart';

abstract class OwnerNotificationRepository {
  Future<Either<AppExceptions, ApiResponse<List<OwnerNotificationModel>>>>
  getOwnerNotifications();

  Future<Either<AppExceptions, ApiResponse<dynamic>>> markAsSeen(String id);

  Future<Either<AppExceptions, ApiResponse<dynamic>>> markAllAsSeen(
    List<String> ids,
  );
}
