import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/events/data/models/events_model.dart';
import 'package:hr_wazen/features/events/data/remote/services/events_service.dart';
import 'package:hr_wazen/features/events/data/remote/source/events_source.dart';
import 'package:hr_wazen/features/notification/data/models/notification_model.dart';
import 'package:hr_wazen/features/notification/data/remote/services/notification_service.dart';
import 'package:hr_wazen/features/notification/data/remote/source/notification_source.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: NotificationSource)
class NotificationSourceImpl implements NotificationSource {
  NotificationSourceImpl(this._notificationService);

  final NotificationService _notificationService;

  @override
  Future<ApiResponse<List<NotificationModel>>> getHrNotifications() {
    return _notificationService.getHrNotifications();
  }

  @override
  Future<ApiResponse<dynamic>> setMarkAsSeen(
    String id,
  ) {
    return _notificationService.setMarkAsSeen(id);
  }

  @override
  Future<ApiResponse<dynamic>> setMarkAllAsSeen(
    List<int> ids,
  ) {
    return _notificationService.setMarkAllAsSeen(ids);
  }
}
