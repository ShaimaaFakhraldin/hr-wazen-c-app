import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:hr_wazen/app_bloc_observer.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';

Future<void> bootstrap(
  FutureOr<Widget> Function() builder,
  BuildConfig buildConfig,
) async {
  Bloc.observer = const AppBlocObserver();
  WidgetsFlutterBinding.ensureInitialized();
  await FlutterDownloader.initialize(debug: true, ignoreSsl: true);

  // WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  // FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  await runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      await dotenv.load(fileName: buildConfig.getString('env') ?? '');
      await configureDependencies(buildConfig: buildConfig);
      runApp(await builder());
    },
    (error, stackTrace) {
      logger.e(error.toString(), stackTrace: stackTrace);
    },
  );
}
