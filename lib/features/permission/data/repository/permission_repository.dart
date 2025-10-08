import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/permission/permission.dart';


abstract class PermissionRepository {
  Future<Either<AppExceptions, PermissionResponse>>
  sendPermissionRequest(SendPermissionData sendPermissionData);
}
