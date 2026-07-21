import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_notification/data/models/owner_notification_model.dart';
import 'package:hr_wazen/features/owner/owner_notification/data/remote/services/owner_notification_service.dart';
import 'package:hr_wazen/features/owner/owner_notification/data/remote/source/owner_notification_source.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: OwnerNotificationSource)
class OwnerNotificationSourceImpl implements OwnerNotificationSource {
  OwnerNotificationSourceImpl(this._ownerNotificationService);

  final OwnerNotificationService _ownerNotificationService;

  @override
  Future<ApiResponse<List<OwnerNotificationModel>>> getOwnerNotifications() {
    return _ownerNotificationService.getOwnerNotifications();
  }

  @override
  Future<ApiResponse<dynamic>> markAsSeen(String id) {
    return _ownerNotificationService.markAsSeen(id);
  }

  @override
  Future<ApiResponse<dynamic>> markAllAsSeen(List<String> ids) {
    return _ownerNotificationService.markAllAsSeen(ids);
  }
}
