import 'package:bloc/bloc.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/core/local/local_storage.dart';
import 'package:hr_wazen/core/local/storage_keys.dart';
import 'package:hr_wazen/core/services/firebase_messaging_service.dart';
import 'package:hr_wazen/features/owner/owner_notification/data/models/owner_notification_model.dart';
import 'package:hr_wazen/features/owner/owner_notification/domain/use_cases/get_owner_notifications_use_case.dart';
import 'package:injectable/injectable.dart';

part 'owner_notification_state.dart';

part 'owner_notification_cubit.freezed.dart';

/// Owner-scoped notifications, backed by the dedicated
/// `notification/owner-notifications` endpoint (a distinct feed from the
/// employee HR notifications — task-manager mentions, not HR alerts).
@injectable
class OwnerNotificationCubit extends Cubit<OwnerNotificationState> {
  OwnerNotificationCubit(
    this.getOwnerNotificationsUseCase,
    this.localStorage,
  ) : super(const OwnerNotificationState.initial());

  final GetOwnerNotificationsUseCase getOwnerNotificationsUseCase;
  final LocalStorage localStorage;

  List<OwnerNotificationModel> notifications = [];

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
      final response = await getOwnerNotificationsUseCase.execute();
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
    List<OwnerNotificationModel> jsonResponse,
  ) async {
    if (jsonResponse.isEmpty) return;
    for (final item in jsonResponse) {
      if (item.readAt == null) {
        final title = item.data.from ?? 'تنبيه';
        final body = item.data.message ?? '';
        await NotificationService.instance.showLocalNotification(
          RemoteMessage(
            data: {'title': title, 'body': body},
          ),
        );
      }
    }
  }
}
