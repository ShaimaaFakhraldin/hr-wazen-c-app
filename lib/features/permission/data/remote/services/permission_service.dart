import 'package:dio/dio.dart';
import 'package:hr_wazen/features/permission/permission.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'permission_service.g.dart';

@RestApi()
@injectable
abstract class PermissionService {
  @factoryMethod
  factory PermissionService(Dio dio) = _PermissionService;

  @POST(PermissionEndpoints.setPermission)
  Future<PermissionResponse> setPermissionRequest(
      @Body() SendPermissionData sendPermissionData
      );

}
