import 'package:dio/dio.dart';
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/features/owner/owner_notification/data/models/owner_notification_model.dart';
import 'package:hr_wazen/features/owner/owner_notification/data/remote/endpoints/owner_notification_endpoints.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'owner_notification_service.g.dart';

@RestApi()
@injectable
abstract class OwnerNotificationService {
  @factoryMethod
  factory OwnerNotificationService(Dio dio) = _OwnerNotificationService;

  @GET(OwnerNotificationEndpoints.getOwnerNotifications)
  Future<ApiResponse<List<OwnerNotificationModel>>> getOwnerNotifications();

  @POST(OwnerNotificationEndpoints.markAsSeen)
  Future<ApiResponse<dynamic>> markAsSeen(@Query('id') String id);

  @POST(OwnerNotificationEndpoints.markAllAsSeen)
  Future<ApiResponse<dynamic>> markAllAsSeen(@Query('ids[]') List<String> ids);
}
