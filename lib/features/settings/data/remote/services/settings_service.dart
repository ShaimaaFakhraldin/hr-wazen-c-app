import 'package:dio/dio.dart';
import 'package:hr_wazen/features/settings/data/models/faq_model.dart';
import 'package:hr_wazen/features/settings/settings.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'settings_service.g.dart';

@RestApi()
@injectable
abstract class SettingsService {
  @factoryMethod
  factory SettingsService(Dio dio) = _SettingsService;

  @GET(SettingsEndpoints.signOut)
  Future<void> signOut(@Query('role') String role);

  @POST(SettingsEndpoints.unRegisterPushNotifications)
  Future<void> unRegisterPushNotifications(
    @Body() String pushNotificationsRequest,
  );
  @GET(SettingsEndpoints.fqaData)
  Future<FaqModel> getFaqData(
      @Query('type') String type,
      );
}
