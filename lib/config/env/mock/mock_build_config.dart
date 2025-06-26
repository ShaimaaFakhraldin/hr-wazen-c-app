import 'package:hr_wazen/config/config.dart';
import 'package:injectable/injectable.dart';

class MockBuildConfig extends BuildConfig {
  @override
  Map<String, dynamic> configs = {'env': '.env.mock'};

  @override
  String get environment => Environment.test;
}
