import 'dart:async';

import 'package:hr_wazen/app_mock.dart';
import 'package:hr_wazen/bootstrap.dart';
import 'package:hr_wazen/config/config.dart';

Future<void> main() async {
  await bootstrap(
    () => const AppMock(),
    MockBuildConfig(),
  );
}
