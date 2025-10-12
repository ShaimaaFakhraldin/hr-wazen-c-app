import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/splash/splash.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SplashRepository)
class SplashRepositoryImpl implements SplashRepository {
  const SplashRepositoryImpl(this._splashDataSource);

  final SplashDataSource _splashDataSource;

  @override
  Future<Either<AppExceptions, AppVersionModel>> getAppVersion(
    String platform,
  ) async {
    try {
      final result = await _splashDataSource.getAppVersion(platform);
      return Right(result);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }
}
