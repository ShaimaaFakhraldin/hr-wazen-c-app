import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/chang_password/chang_password.dart';
import 'package:injectable/injectable.dart';

@injectable
class ChangePasswordUseCase {
  const ChangePasswordUseCase(this._passwordRepository);

  final ChangePasswordRepository _passwordRepository;

  Future<Either<AppExceptions, ApiResponse<dynamic>>> execute({
    required NewPasswordModel newPassword,
  }) {
    return _passwordRepository.setNewPassword(newPassword);
  }
}
