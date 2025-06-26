import 'package:hr_wazen/config/config.dart';
import 'package:injectable/injectable.dart';

class DevBuildConfig extends BuildConfig {
  @override
  Map<String, dynamic> configs = {'env': '.env.dev'};

  @override
  String get environment => Environment.dev;
}
