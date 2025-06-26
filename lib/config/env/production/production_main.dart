import 'dart:async';

import 'package:hr_wazen/app.dart';
import 'package:hr_wazen/bootstrap.dart';
import 'package:hr_wazen/config/config.dart';

Future<void> main() async {
  await bootstrap(
    () => const App(),
    ProductionBuildConfig(),
  );
}
