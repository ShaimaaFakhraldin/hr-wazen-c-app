import 'dart:async';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
// import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:hr_wazen/app_bloc_observer.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/services/firebase_messaging_service.dart';
import 'package:hr_wazen/firebase_options.dart';
Future<void> bootstrap(
  FutureOr<Widget> Function() builder,
  BuildConfig buildConfig,
) async {
  Bloc.observer = const AppBlocObserver();
  // WidgetsFlutterBinding.ensureInitialized();
  // await FlutterDownloader.initialize(debug: true, ignoreSsl: true);
  await runZonedGuarded(
    () async {
      await dotenv.load(fileName: buildConfig.getString('env') ?? '');
      await configureDependencies(buildConfig: buildConfig);
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      await NotificationService.instance.init();
      await NotificationService.instance.requestPermissionN();
      FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
      runApp(await builder());
    },
    (error, stackTrace) {
      logger.e(error.toString(), stackTrace: stackTrace);
    },
  );
}

