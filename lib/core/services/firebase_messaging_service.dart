// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:hr_wazen/features/notification/presentation/cubits/notification_cubit.dart';
// import 'package:injectable/injectable.dart';
//
// @lazySingleton
// class FirebaseNotificationService {
//   final FirebaseMessaging _messaging = FirebaseMessaging.instance;
//   final NotificationCubit _notificationCubit;
//
//   FirebaseNotificationService(this._notificationCubit);
//
//   Future<void> initializeNotifications() async {
//     await _messaging.requestPermission();
//
//     // ✅ Get Token
//     final token = await _messaging.getToken();
//
//     if (token != null) {
//       // ✅ Send to backend
//       await _notificationCubit.sendFcmToken();
//     }
//
//     // ✅ Listen for foreground messages
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       print("🔔 New FCM message: ${message.notification?.title}");
//     });
//   }
// }
// notification_service.dart
// Service to setup FCM + show local notifications (foreground) using
// firebase_messaging + flutter_local_notifications.
// Usage:
// 1) Call `await NotificationService.instance.init()` once (before runApp or in main)
// 2) Optionally request permission: `await NotificationService.instance.requestPermission()`
// 3) Get token: `await NotificationService.instance.getToken()`
// 4) Configure listeners: `await NotificationService.instance.configure(onMessage: ..., onMessageOpenedApp: ...)`

import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// -----------------------------------------------------------------------------
// Background message handler - must be a top-level function
// Note: avoid using Flutter plugins that require UI initialization here.
// The platform (Android/iOS) will usually show notifications for messages
// that include the `notification` payload.
// -----------------------------------------------------------------------------
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  debugPrint('[firebase_background] messageId: ${message.messageId}');
  // You can do light background processing here (analytics, silent updates...)
}

// -----------------------------------------------------------------------------
// NotificationService singleton
// - init(): initialize flutter_local_notifications + register background handler
// - requestPermission(): asks user for notification permission (iOS / Android)
// - getToken(): returns the FCM token
// - configure(...): wires up onMessage / onMessageOpenedApp and handles getInitialMessage
// - showLocalNotification(): display notification locally (used for foreground messages)
// -----------------------------------------------------------------------------
class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final FlutterLocalNotificationsPlugin _localNotifications =
  FlutterLocalNotificationsPlugin();

  // Android channel used for local notifications
  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'high_importance_channel', // id
    'High Importance Notifications', // name
    description: 'This channel is used for important notifications.',
    importance: Importance.max,
  );

  /// initialize the plugin & create Android channel
  Future<void> init() async {
    // Android: create channel
    await _localNotifications
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_channel);

    // Initialization settings for each platform
    const androidInit = AndroidInitializationSettings('@mipmap/launcher_icon');
    const iosInit = DarwinInitializationSettings();


    const initSettings = InitializationSettings(
      android: androidInit,
      iOS: iosInit,
    );

    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse resp) {
        debugPrint('Local notification clicked, payload=${resp.payload}');
        // You can forward this payload to your app navigation logic if needed
      },
    );

    // register background handler for firebase messaging
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    debugPrint('NotificationService initialized');
  }

  /// Request permission from the user (iOS / Android)
  /// Returns true if authorized or provisional
  Future<bool> requestPermission() async {
    final settings = await FirebaseMessaging.instance.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    final granted = settings.authorizationStatus ==
        AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional;

    debugPrint('Notification permission status: ${settings.authorizationStatus}');
    return granted;
  }

  /// Get FCM token (nullable)
  Future<String?> getToken() async {
    try {
      final token = await FirebaseMessaging.instance.getToken();
      debugPrint('FCM token: $token');
      return token;
    } catch (e) {
      debugPrint('Error while fetching FCM token: $e');
      return null;
    }
  }

  /// Configure runtime listeners
  /// - onMessage: when app is foreground (we already show a local notification)
  /// - onMessageOpenedApp: when user taps a notification and app opens
  Future<void> configure({
    void Function(RemoteMessage message)? onMessage,
    void Function(RemoteMessage message)? onMessageOpenedApp,
  }) async {
    // Foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      debugPrint('[onMessage] ${message.notification?.title}');

      // Show a local notification so user sees notification while app is foreground
      await showLocalNotification(message);

      if (onMessage != null) onMessage(message);
    });

    // When user taps the notification and opens the app (background -> foreground)
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint('[onMessageOpenedApp] ${message.notification?.title}');
      if (onMessageOpenedApp != null) onMessageOpenedApp(message);
    });

    // When app is terminated and launched by a notification
    final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage != null) {
      debugPrint('[getInitialMessage] ${initialMessage.notification?.title}');
      if (onMessageOpenedApp != null) onMessageOpenedApp(initialMessage);
    }
  }

  /// Display a local notification for a RemoteMessage (used in foreground)
  Future<void> showLocalNotification(RemoteMessage message) async {
    final notification = message.notification;
    if (notification == null) return;

    final androidDetails = AndroidNotificationDetails(
      _channel.id,
      _channel.name,
      channelDescription: _channel.description,
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
    );

    final iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    final platform = NotificationDetails(android: androidDetails, iOS: iosDetails);

    await _localNotifications.show(
      notification.hashCode,
      notification.title,
      notification.body,
      platform,
      payload: message.data.isNotEmpty ? message.data.toString() : null,
    );
  }
}
