import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class AppEnvironment {
  static const String _baseUrl = 'BASE_URL';
  static const String _stagingUrl = 'STAGING_URL';

  String get baseUrl => dotenv.get(_baseUrl);
  String get stagingUrl => dotenv.get(_stagingUrl);
}
