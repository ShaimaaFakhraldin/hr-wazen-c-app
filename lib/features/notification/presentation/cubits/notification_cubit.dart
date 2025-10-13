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
            return n.copyWith(isSeen: true);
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
        notifications = notifications
            .map((n) => n.copyWith(isSeen: true))
            .toList();

        emit(const NotificationState.markAllAsSeenSuccess());
        emit(NotificationState.notificationListLoaded(notifications));
      },
    );
  }


  Future<void> sendFcm() async {
    emit(const NotificationState.notificationListLoading());
    String? token = await NotificationService.instance.getToken();

    if (token != null) {
      final response = await sendFcmTokenUseCase.execute(token);
      response.fold(
              (failure) => debugPrint('Failed to get FCM Token'),
              (data) =>debugPrint(data.message));
       }
    else {
      debugPrint('Failed to get FCM Token');
    }
  }

  // ---------------------------------------------------------------------------
  // 🚀 Main initialization flow
  // ---------------------------------------------------------------------------
  Future<void> initializeNotifications() async {
    // ✅ 1. طلب إذن الإشعارات من النظام
    final granted = await NotificationService.instance.requestPermission();

    // ✅ 2. إرسال الـ FCM Token للباك‌اند بعد الحصول على الإذن
    if (granted) {
      final token = await NotificationService.instance.getToken();
      if (token != null) {
        final response = await sendFcmTokenUseCase.execute(token);
        response.fold(
              (failure) => debugPrint('❌ Failed to send FCM Token: $failure'),
              (data) => debugPrint('✅ FCM Token sent: ${data.message}'),
        );
      }
    } else {
      debugPrint('🔕 Notifications permission denied');
    }

    // ✅ 3. تفعيل المستمعين (listeners)
    await NotificationService.instance.configure(
      onMessage: (RemoteMessage message) async {
        debugPrint('📩 Foreground message: ${message.notification?.title}');
        await loadNotificationList(); // إعادة تحميل الإشعارات
      },
      onMessageOpenedApp: (RemoteMessage message) {
        debugPrint('📬 Notification clicked: ${message.data}');
        // هنا ممكن تعمل navigation حسب البيانات القادمة من السيرفر
      },
    );

    // ✅ 4. تحميل الإشعارات أول مرة
    await loadNotificationList();
  }



  // ---------------------------------------------------------------------------
  // 🔔 FCM Token registration
  // ---------------------------------------------------------------------------
  // Future<void> _registerFcmToken() async {
  //   final token = await FirebaseMessaging.instance.getToken();
  //   if (token == null) {
  //     debugPrint('Failed to get FCM Token');
  //     return;
  //   }
  //
  //   final response = await sendFcmTokenUseCase.execute(token);
  //   response.fold(
  //         (failure) => debugPrint(' Failed to send FCM Token'),
  //         (data) => debugPrint('FCM Token sent successfully: ${data.message}'),
  //   );
  // }

  // ---------------------------------------------------------------------------
  // Listen to FCM messages
  // ---------------------------------------------------------------------------
  Future<void> _initializeFcmListeners() async {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint('📩 New FCM message: ${message.notification?.title}');
    });
  }
}

