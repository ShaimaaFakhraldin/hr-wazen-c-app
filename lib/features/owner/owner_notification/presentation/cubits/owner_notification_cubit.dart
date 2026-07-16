import 'package:bloc/bloc.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/core/local/local_storage.dart';
import 'package:hr_wazen/core/local/storage_keys.dart';
import 'package:hr_wazen/core/services/firebase_messaging_service.dart';
import 'package:hr_wazen/features/notification/data/models/notification_model.dart';
import 'package:hr_wazen/features/notification/domain/use_cases/get_hr_notifications_use_case.dart';
import 'package:hr_wazen/features/notification/domain/use_cases/send_fcm_token_use_case.dart';
import 'package:hr_wazen/features/notification/domain/use_cases/set_mark_all_as_seen_use_case.dart';
import 'package:hr_wazen/features/notification/domain/use_cases/set_mark_as_seen_use_case.dart';
import 'package:injectable/injectable.dart';

part 'owner_notification_state.dart';

part 'owner_notification_cubit.freezed.dart';

/// Owner-scoped mirror of the employee `NotificationCubit`.
///
/// Hits the exact same `notification/getHrNotifications` endpoint and
/// use cases as the employee side (the backend differentiates the
/// response by the caller's role/token), kept as a separate cubit so
/// the owner and employee roles hold independent notification state
/// while the app is running under either role.
@injectable
class OwnerNotificationCubit extends Cubit<OwnerNotificationState> {
  OwnerNotificationCubit(
    this.getHrNotificationsUseCase,
    this.setMarkAllAsSeenUseCase,
    this.markAsSeenUseCase,
    this.sendFcmTokenUseCase,
    this.localStorage,
  ) : super(const OwnerNotificationState.initial());

  final GetHrNotificationsUseCase getHrNotificationsUseCase;
  final SetMarkAllAsSeenUseCase setMarkAllAsSeenUseCase;
  final SetMarkAsSeenUseCase markAsSeenUseCase;
  final SendFcmTokenUseCase sendFcmTokenUseCase;
  final LocalStorage localStorage;

  List<NotificationModel> notifications = [];

  // ---------------------------------------------------------------------------
  // 📬 Load all notifications
  // ---------------------------------------------------------------------------
  Future<void> loadNotificationList() async {
    final token = await localStorage.get(StorageKeys.token);
    final isEnabled = await localStorage.get(
      StorageKeys.isNotificationsEnabled,
    );
    if (token != null) {
      emit(const OwnerNotificationState.notificationListLoading());
      final response = await getHrNotificationsUseCase.execute();
      await response.fold(
        (failure) {
          emit(OwnerNotificationState.notificationListError(failure));
        },
        (success) async {
          if (success.data != null && success.data!.isNotEmpty) {
            notifications = success.data!;
            if (isEnabled == 'true') {
              await showLocalNotificationsFromServerResponse(notifications);
            }
            emit(OwnerNotificationState.notificationListLoaded(notifications));
          } else {
            emit(const OwnerNotificationState.notificationListEmpty());
          }
        },
      );
    }
  }

  // ---------------------------------------------------------------------------
  // ✅ Mark a single notification as seen
  // ---------------------------------------------------------------------------
  Future<void> markNotificationAsSeen(String id) async {
    emit(const OwnerNotificationState.markAsSeenLoading());

    final response = await markAsSeenUseCase.execute(id);

    response.fold(
      (failure) => emit(OwnerNotificationState.markAsSeenError(failure)),
      (_) {
        notifications = notifications.map((n) {
          if (n.id.toString() == id) {
            return n.copyWith(seen: 1);
          }
          return n;
        }).toList();

        emit(OwnerNotificationState.markAsSeenSuccess(id));
        emit(OwnerNotificationState.notificationListLoaded(notifications));
      },
    );
  }

  // ---------------------------------------------------------------------------
  // ✅ Mark all notifications as seen
  // ---------------------------------------------------------------------------
  Future<void> markAllNotificationsAsSeen() async {
    emit(const OwnerNotificationState.markAllAsSeenLoading());

    final ids = notifications
        .map((n) => n.id)
        .whereType<int>()
        .toList();

    final response = await setMarkAllAsSeenUseCase.execute({'ids': ids});

    response.fold(
      (failure) => emit(OwnerNotificationState.markAllAsSeenError(failure)),
      (_) {
        notifications = notifications.map((n) => n.copyWith(seen: 1)).toList();

        emit(const OwnerNotificationState.markAllAsSeenSuccess());
        emit(OwnerNotificationState.notificationListLoaded(notifications));
      },
    );
  }

  Future<void> sendFcm() async {
    final apnsToken = await NotificationService.instance.getAPNSToken();
    debugPrint('============================================');
    debugPrint('APNs Token: $apnsToken');

    final token = await NotificationService.instance.getToken();
    debugPrint('FCM Token: $token');
    debugPrint('============================================');

    if (token != null) {
      final response = await sendFcmTokenUseCase.execute(token);
      response.fold(
        (failure) => debugPrint('Failed to send FCM Token to backend'),
        (data) => debugPrint('FCM Token sent: ${data.message}'),
      );
    } else {
      debugPrint('FCM Token is NULL — check APNs setup in Firebase Console');
    }
  }

  // ---------------------------------------------------------------------------
  //  Main initialization flow
  // ---------------------------------------------------------------------------
  Future<void> initializeNotifications() async {
    await NotificationService.instance.configure(
      onMessage: (RemoteMessage message) async {
        await loadNotificationList();
      },
      onMessageOpenedApp: (RemoteMessage message) {},
    );

    await loadNotificationList();
  }

  Future<void> showLocalNotificationsFromServerResponse(
    List<NotificationModel> jsonResponse,
  ) async {
    if (jsonResponse.isEmpty) return;
    for (final item in jsonResponse) {
      if (item.seen == 1) {
        final title = item.title ?? 'تنبيه';
        final body = item.body ?? '';
        await NotificationService.instance.showLocalNotification(
          RemoteMessage(
            data: {'title': title, 'body': body},
          ),
        );
      }
    }
  }
}
