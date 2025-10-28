import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/notification/data/models/notification_model.dart';

abstract class NotificationSource {
  Future<ApiResponse<List<NotificationModel>>> getHrNotifications();

  Future<ApiResponse<dynamic>> setMarkAsSeen(
    String id,
  );

  Future<ApiResponse<dynamic>> setMarkAllAsSeen(Map<String, List<int>>ids,
  );

  Future<ApiResponse<dynamic>> sendFcmToken(
      String token,
      );
}
