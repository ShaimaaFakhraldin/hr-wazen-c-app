import 'package:hr_wazen/features/permission/permission.dart';

import 'package:injectable/injectable.dart';

@Injectable(as: PermissionSource)
class PermissionSourceImpl implements PermissionSource {
  PermissionSourceImpl(this._permissionService);

  final PermissionService _permissionService;

  @override
  Future<PermissionResponse> setPermissionRequest(SendPermissionData sendPermissionData) {
    return _permissionService.setPermissionRequest(sendPermissionData);
  }

}
