import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/chang_password/chang_password.dart';
import 'package:hr_wazen/features/chang_password/data/models/change_password_form.dart';
import 'package:hr_wazen/features/chang_password/data/models/new_password_model.dart';

abstract class ChangePasswordRepository {

  Future<Either<AppExceptions, ApiResponse<dynamic>>>
  setNewPassword(NewPasswordModel newPassword);

  Future<Either<AppExceptions, ApiResponse<dynamic>>>
  setOwnerNewPassword(ChangePasswordForm newPassword);
}