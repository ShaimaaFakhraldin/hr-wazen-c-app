part of 'notification_cubit.dart';

@freezed
sealed class NotificationState with _$NotificationState {
  const factory NotificationState.initial() = _Initial;

  // ---------------------------------------------------------------------------
  // 📬 Get HR Notifications
  // ---------------------------------------------------------------------------
  const factory NotificationState.notificationListLoading() =
      _NotificationListLoading;

  const factory NotificationState.notificationListLoaded(
    List<NotificationModel> notifications,
  ) = _NotificationListLoaded;

  const factory NotificationState.notificationListEmpty() =
      _NotificationListEmpty;

  const factory NotificationState.notificationListError(
    AppExceptions error,
  ) = _NotificationListError;

  // ---------------------------------------------------------------------------
  // ✅ Mark Single Notification as Seen
  // ---------------------------------------------------------------------------
  const factory NotificationState.markAsSeenLoading() = _MarkAsSeenLoading;

  const factory NotificationState.markAsSeenSuccess(
    String notificationId,
  ) = _MarkAsSeenSuccess;

  const factory NotificationState.markAsSeenError(
    AppExceptions error,
  ) = _MarkAsSeenError;

  // ---------------------------------------------------------------------------
  // ✅ Mark All Notifications as Seen
  // ---------------------------------------------------------------------------
  const factory NotificationState.markAllAsSeenLoading() =
      _MarkAllAsSeenLoading;

  const factory NotificationState.markAllAsSeenSuccess() =
      _MarkAllAsSeenSuccess;

  const factory NotificationState.markAllAsSeenError(
    AppExceptions error,
  ) = _MarkAllAsSeenError;
}
