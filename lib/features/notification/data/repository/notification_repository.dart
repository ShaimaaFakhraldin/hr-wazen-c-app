import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/notification/data/models/notification_model.dart';

abstract class NotificationRepository {
  Future<Either<AppExceptions, ApiResponse<List<NotificationModel>>>>
  getHrNotifications();

  Future<Either<AppExceptions, ApiResponse<dynamic>>> setMarkAsSeen(
    String id,
  );

  Future<Either<AppExceptions, ApiResponse<dynamic>>> setMarkAllAsSeen(
    Map<String, List<int>> ids,
  );

  Future<Either<AppExceptions, ApiResponse<dynamic>>> sendFcmTokenToBackend(
      String token,
      );
}
