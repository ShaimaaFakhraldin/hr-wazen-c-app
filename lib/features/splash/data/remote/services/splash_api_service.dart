import 'package:hr_wazen/features/splash/splash.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'splash_api_service.g.dart';

@RestApi()
@injectable
abstract class SplashApiService {
  @factoryMethod
  factory SplashApiService(Dio dio) = _SplashApiService;

  @GET(SplashEndpoints.version)
  Future<AppVersionModel> getAppVersion(
    @Query('platform') String platform,
  );
}
