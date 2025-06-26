import 'package:hr_wazen/config/config.dart';
import 'package:injectable/injectable.dart';

class ProductionBuildConfig extends BuildConfig {
  @override
  Map<String, dynamic> configs = {'env': '.env.production'};

  @override
  String get environment => Environment.prod;
}
