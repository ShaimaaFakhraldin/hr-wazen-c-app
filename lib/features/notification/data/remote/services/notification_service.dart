import 'package:dio/dio.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/notification/data/models/notification_model.dart';
import 'package:hr_wazen/features/notification/data/remote/endpoints/notification_endpoints.dart';

import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'notification_service.g.dart';

@RestApi()
@injectable
abstract class NotificationService {
  @factoryMethod
  factory NotificationService(Dio dio) = _NotificationService;

  @GET(NotificationEndpoints.getHrNotifications)
  Future<ApiResponse<List<NotificationModel>>> getHrNotifications();

  @POST(NotificationEndpoints.markAsSeen)
  @FormUrlEncoded()
  Future<ApiResponse<dynamic>> setMarkAsSeen(@Field('id') String id,
  );

  @POST(NotificationEndpoints.markAllAsSeen)
  Future<ApiResponse<dynamic>> setMarkAllAsSeen(
    @Body() Map<String, List<int>> ids,
  );

  @POST(NotificationEndpoints.saveFcm)
  Future<ApiResponse<dynamic>> sendFcmToken(
          @Field('fcm_token')  String token,
      );
}
