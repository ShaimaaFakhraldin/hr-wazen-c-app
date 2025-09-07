import 'package:hr_wazen/features/splash/splash.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SplashDataSource)
class SplashSourceImpl implements SplashDataSource {
  const SplashSourceImpl(this._splashApiService);

  final SplashApiService _splashApiService;

  @override
  Future<AppVersionModel> getAppVersion(String platform) {
    return _splashApiService.getAppVersion(platform);
  }
}
