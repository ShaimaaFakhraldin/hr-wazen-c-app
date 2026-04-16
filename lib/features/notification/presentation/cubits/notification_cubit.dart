import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/bootstrap.dart';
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

part 'notification_state.dart';

part 'notification_cubit.freezed.dart';

@injectable
class NotificationCubit extends Cubit<NotificationState> {
  NotificationCubit(
    this.getHrNotificationsUseCase,
    this.setMarkAllAsSeenUseCase,
    this.markAsSeenUseCase,
    this.sendFcmTokenUseCase,
    this.localStorage,
  ) : super(const NotificationState.initial());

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
      emit(const NotificationState.notificationListLoading());
      final response = await getHrNotificationsUseCase.execute();
      await response.fold(
        (failure) {
          emit(NotificationState.notificationListError(failure));
        },
        (success) async {
          if (success.data != null && success.data!.isNotEmpty) {
            notifications = success.data!;
            if (isEnabled == 'true') {
              await showLocalNotificationsFromServerResponse(notifications);
            }
            emit(NotificationState.notificationListLoaded(success.data!));
          } else {
            emit(const NotificationState.notificationListEmpty());
          }
        },
      );
    }
  }

  // ---------------------------------------------------------------------------
  // ✅ Mark a single notification as seen
  // ---------------------------------------------------------------------------
  Future<void> markNotificationAsSeen(String id) async {
    emit(const NotificationState.markAsSeenLoading());

    final response = await markAsSeenUseCase.execute(id);

    response.fold(
      (failure) => emit(NotificationState.markAsSeenError(failure)),
      (_) async {
        // update local list
        notifications = notifications.map((n) {
          if (n.id.toString() == id) {
            return n.copyWith(seen: 1);
          }
          return n;
        }).toList();

        emit(NotificationState.markAsSeenSuccess(id));
        emit(NotificationState.notificationListLoaded(notifications));
      },
    );
  }

  // ---------------------------------------------------------------------------
  // ✅ Mark all notifications as seen
  // ---------------------------------------------------------------------------
  Future<void> markAllNotificationsAsSeen() async {
    emit(const NotificationState.markAllAsSeenLoading());

    // collect all IDs to send to API
    final ids = notifications
        .map((n) => n.id)
        .whereType<int>() // filters out nulls and keeps only non-null ints
        .toList();

    final response = await setMarkAllAsSeenUseCase.execute({'ids': ids});

    response.fold(
      (failure) => emit(NotificationState.markAllAsSeenError(failure)),
      (_) async {
        // mark all locally as seen
        notifications = notifications.map((n) => n.copyWith(seen: 1)).toList();

        emit(const NotificationState.markAllAsSeenSuccess());
        emit(NotificationState.notificationListLoaded(notifications));
      },
    );
  }

  Future<void> sendFcm() async {
    emit(const NotificationState.notificationListLoading());

    // Print APNs token first (iOS only)
    final apnsToken =
        await NotificationService.instance.getAPNSToken();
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
    // await NotificationService.instance.init();
    // await NotificationService.instance.requestPermissionN();

    await NotificationService.instance.configure(
      onMessage: (RemoteMessage message) async {
        await loadNotificationList();
      },
      onMessageOpenedApp: (RemoteMessage message) {
        //  data['screen']
      },
    );

    await loadNotificationList();
  }

  Future<void> showLocalNotificationsFromServerResponse(
    List<NotificationModel> jsonResponse,
  ) async {
    try {
      if (jsonResponse.isNotEmpty) {
        for (final item in jsonResponse) {
          if (item.seen == 1) {
            final title = item.title ?? 'تنبيه';
            final body = item.body ?? "";
            await NotificationService.instance.showLocalNotification(
              RemoteMessage(
                data: {'title': title, 'body': body},
              ),
            );
          }
        }
      } else {
        print('⚠️ لا توجد بيانات في الـ response');
      }
    } catch (e, st) {
      print(' خطأ في عرض الإشعار: $e');
      print(st);
    }
  }
}
