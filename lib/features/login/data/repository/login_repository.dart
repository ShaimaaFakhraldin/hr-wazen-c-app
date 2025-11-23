import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/login/login.dart';

abstract class LoginRepository {

  Future<Either<AppExceptions, LoginModel>>
login(LoginFormModel loginFormEntity);

  Future<Either<AppExceptions, ApiResponse<dynamic>>>
  forgetPassword(ForgetPasswordFormModel formEntity);

  Future<Either<AppExceptions, OwnerLoginModel>>
  loginOwner(LoginFormModel loginFormEntity);
}