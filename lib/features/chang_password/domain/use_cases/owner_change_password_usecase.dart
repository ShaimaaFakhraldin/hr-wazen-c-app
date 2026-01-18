import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/chang_password/chang_password.dart';
import 'package:hr_wazen/features/chang_password/data/models/change_password_form.dart';
import 'package:injectable/injectable.dart';

@injectable
class OwnerChangePasswordUsecase {
  const OwnerChangePasswordUsecase(this._passwordRepository);

  final ChangePasswordRepository _passwordRepository;

  Future<Either<AppExceptions, ApiResponse<dynamic>>> execute({
    required ChangePasswordForm newPassword,
  }) {
    return _passwordRepository.setOwnerNewPassword(newPassword);
  }
}
