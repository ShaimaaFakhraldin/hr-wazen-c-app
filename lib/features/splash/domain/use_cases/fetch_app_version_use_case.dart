import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/splash/splash.dart';
import 'package:injectable/injectable.dart';

@Injectable()
class FetchAppVersionUseCase {
  const FetchAppVersionUseCase(this._splashRepository);

  final SplashRepository _splashRepository;

  Future<Either<AppExceptions, AppVersionModel>> execute(String platform) {
    return _splashRepository.getAppVersion(platform);
  }
}
