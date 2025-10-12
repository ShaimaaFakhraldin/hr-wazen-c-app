import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/permission/permission.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: PermissionRepository)
class PermissionRepositoryImpl implements PermissionRepository {
  PermissionRepositoryImpl(this._permissionSource);

  final PermissionSource _permissionSource;

  @override
  Future<Either<AppExceptions, PermissionResponse>>
  sendPermissionRequest(SendPermissionData sendPermissionData) async {
    try {
      final response = await _permissionSource.setPermissionRequest(sendPermissionData);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }


}
