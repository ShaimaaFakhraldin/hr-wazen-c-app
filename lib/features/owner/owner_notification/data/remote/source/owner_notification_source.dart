import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_notification/data/models/owner_notification_model.dart';

abstract class OwnerNotificationSource {
  Future<ApiResponse<List<OwnerNotificationModel>>> getOwnerNotifications();

  Future<ApiResponse<dynamic>> markAsSeen(String id);

  Future<ApiResponse<dynamic>> markAllAsSeen(List<String> ids);
}
