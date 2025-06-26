import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/splash/splash.dart';
import 'package:dartz/dartz.dart';

abstract class SplashRepository {
  Future<Either<AppExceptions, AppVersionModel>> getAppVersion(String platform);
}
