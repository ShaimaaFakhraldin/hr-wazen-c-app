import 'package:hr_wazen/features/permission/permission.dart';

abstract class PermissionSource {
  Future<PermissionResponse> setPermissionRequest(
      SendPermissionData sendPermissionData
      );
}
