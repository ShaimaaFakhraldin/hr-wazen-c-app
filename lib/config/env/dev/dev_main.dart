import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:hr_wazen/app.dart';
import 'package:hr_wazen/bootstrap.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/services/firebase_messaging_service.dart';
import 'package:hr_wazen/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FlutterDownloader.initialize(debug: true, ignoreSsl: true);
  print('firebase before');
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } on FirebaseException catch (e) {
    if (e.code != 'duplicate-app') rethrow;
  }

  await NotificationService.instance.init();
  await NotificationService.instance.requestPermissionN();

  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  print('firebase after');
  await bootstrap(() => const App(), DevBuildConfig());
}
