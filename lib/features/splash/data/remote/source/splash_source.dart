import 'package:hr_wazen/features/splash/splash.dart';

abstract class SplashDataSource {
  Future<AppVersionModel> getAppVersion(String platform);
}
