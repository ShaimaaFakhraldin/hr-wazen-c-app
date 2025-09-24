import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/permission/permission.dart';

import 'package:injectable/injectable.dart';

@injectable
class SetPermissionRequestUseCase {
  const SetPermissionRequestUseCase(this._permissionRepository);

  final PermissionRepository _permissionRepository;

  Future<Either<AppExceptions, PermissionResponse>>
  execute({
    required  SendPermissionData sendPermissionData,
  }) {
    return _permissionRepository.sendPermissionRequest(sendPermissionData);
  }
}
