import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:hr_wazen/app.dart';
import 'package:hr_wazen/bootstrap.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await bootstrap(() => const App(), DevBuildConfig());
}
