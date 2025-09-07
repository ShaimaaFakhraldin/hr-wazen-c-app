import 'dart:async';

import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/di/dependencies.config.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

final getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init', // default
  preferRelativeImports: true, // default
)
FutureOr<GetIt> configureDependencies({required BuildConfig buildConfig}) =>
    getIt.init(environment: buildConfig.environment);
