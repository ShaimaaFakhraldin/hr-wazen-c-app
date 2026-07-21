part of 'owner_notification_cubit.dart';

@freezed
sealed class OwnerNotificationState with _$OwnerNotificationState {
  const factory OwnerNotificationState.initial() = _Initial;

  // ---------------------------------------------------------------------------
  // 📬 Get Owner Notifications
  // ---------------------------------------------------------------------------
  const factory OwnerNotificationState.notificationListLoading() =
      _NotificationListLoading;

  const factory OwnerNotificationState.notificationListLoaded(
    List<OwnerNotificationModel> notifications,
  ) = _NotificationListLoaded;

  const factory OwnerNotificationState.notificationListEmpty() =
      _NotificationListEmpty;

  const factory OwnerNotificationState.notificationListError(
    AppExceptions error,
  ) = _NotificationListError;

  // ---------------------------------------------------------------------------
  // ✅ Mark Single Notification as Seen
  // ---------------------------------------------------------------------------
  const factory OwnerNotificationState.markAsSeenError(
    AppExceptions error,
  ) = _MarkAsSeenError;

  // ---------------------------------------------------------------------------
  // ✅ Mark All Notifications as Seen
  // ---------------------------------------------------------------------------
  const factory OwnerNotificationState.markAllAsSeenLoading() =
      _MarkAllAsSeenLoading;

  const factory OwnerNotificationState.markAllAsSeenSuccess() =
      _MarkAllAsSeenSuccess;

  const factory OwnerNotificationState.markAllAsSeenError(
    AppExceptions error,
  ) = _MarkAllAsSeenError;
}
