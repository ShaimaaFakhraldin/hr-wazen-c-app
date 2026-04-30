import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hr_wazen/firebase_options.dart';

Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  debugPrint(
    ' [Background Message] Title: ${message.notification?.title},'
    ' Data: ${message.data}',
  );
  // Re-initialize flutter_local_notifications in this isolate
  await NotificationService.instance.init();
  await NotificationService.instance.showLocalNotification(message);
}

class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'high_importance_channel',
    'High Importance Notifications',
    description: 'Used for important notifications.',
    importance: Importance.max,
  );

  // ---------------------------------------------------------------------------
  //  init()
  // ---------------------------------------------------------------------------
  Future<void> init() async {
    await _localNotifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_channel);

    const androidInit = AndroidInitializationSettings('@mipmap/launcher_icon');
    const iosInit = DarwinInitializationSettings();

    const initSettings = InitializationSettings(
      android: androidInit,
      iOS: iosInit,
    );

    await _localNotifications.initialize(
      settings: initSettings,
      onDidReceiveNotificationResponse: (response) async {
        debugPrint(' Local notification clicked: ${response.payload}');
      },
    );

    // iOS: required to show notifications when app is in foreground
    await _messaging.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    debugPrint(' NotificationService initialized');
  }

  // ---------------------------------------------------------------------------
  // ---------------------------------------------------------------------------
  Future<bool> requestPermissionN() async {
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    final granted =
        settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional;

    debugPrint(
      ' Notification permission: ${settings.authorizationStatus}',
    );
    return granted;
  }

  // ---------------------------------------------------------------------------
  // ---------------------------------------------------------------------------
  Future<String?> getAPNSToken() => _messaging.getAPNSToken();

  Future<String?> getToken() async {
    try {
      // On iOS, APNs token must be available before FCM token can be retrieved
      if (Platform.isIOS) {
        var apnsToken = await _messaging.getAPNSToken();
        var retries = 0;
        while (apnsToken == null && retries < 5) {
          await Future<void>.delayed(const Duration(seconds: 1));
          apnsToken = await _messaging.getAPNSToken();
          retries++;
        }
        if (apnsToken == null) {
          debugPrint(' APNs token not available — simulator or APNs not configured');
        } else {
          debugPrint(' APNs Token: $apnsToken');
        }
      }
      final token = await _messaging.getToken();
      debugPrint(' FCM Token: $token');
      return token;
    } on FirebaseException catch (e) {
      if (e.code == 'apns-token-not-set') {
        debugPrint(' FCM not supported on iOS simulator');
      } else {
        debugPrint(' Error getting FCM token: $e');
      }
      return null;
    } catch (e) {
      debugPrint(' Error getting FCM token: $e');
      return null;
    }
  }

  // ---------------------------------------------------------------------------
  // Listeners
  // ---------------------------------------------------------------------------
  Future<void> configure({
    required Future<void> Function(RemoteMessage message) onMessage,
    required void Function(RemoteMessage message) onMessageOpenedApp,
  }) async {
    //  Foreground messages
    FirebaseMessaging.onMessage.listen((message) async {
      debugPrint(
        ' [Foreground] Title: ${message.notification?.title},'
        ' Data: ${message.data}',
      );
      await showLocalNotification(message);
      await onMessage(message);
    });

    //  Background → Foreground
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      debugPrint(' [onMessageOpenedApp] ${message.notification?.title}');
      onMessageOpenedApp(message);
    });

    //  Terminated
    final initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) {
      debugPrint(
        ' [getInitialMessage] ${initialMessage.notification?.title}',
      );
      onMessageOpenedApp(initialMessage);
    }
  }

  // ---------------------------------------------------------------------------
  //  (Foreground أو Background)
  // ---------------------------------------------------------------------------
  Future<void> showLocalNotification(RemoteMessage message) async {
    try {
      final title = message.notification?.title ??
          message.data['title']?.toString() ??
          'تنبيه';
      final body = message.notification?.body ??
          message.data['body']?.toString() ??
          '';

      final androidDetails = AndroidNotificationDetails(
        _channel.id,
        _channel.name,
        channelDescription: _channel.description,
        importance: Importance.max,
        priority: Priority.high,
      );

      const iosDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      );

      final platform = NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      );

      final notificationId =
          DateTime.now().millisecondsSinceEpoch.remainder(100000);
      await _localNotifications.show(
        id: notificationId,
        title: title,
        body: body,
        notificationDetails: platform,
        payload: message.data.isNotEmpty ? message.data.toString() : null,
      );

      debugPrint(' Local notification shown: $title');
    } catch (e) {
      debugPrint(' Error showing local notification: $e');
    }
  }
}
