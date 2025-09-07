import 'package:dio/dio.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/settings/settings.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'settings_service.g.dart';

@RestApi()
@injectable
abstract class SettingsService {
  @factoryMethod
  factory SettingsService(Dio dio) = _SettingsService;

  @POST(SettingsEndpoints.signOut)
  Future<void> signOut();

  @POST(SettingsEndpoints.unRegisterPushNotifications)
  Future<void> unRegisterPushNotifications(
    @Body() String pushNotificationsRequest,
  );
}
