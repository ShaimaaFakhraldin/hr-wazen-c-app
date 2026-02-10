
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/login/login.dart';

abstract class LoginSource {
  Future<LoginModel> login(
      LoginFormModel loginFormEntity,
      );
  Future<GeneralApiResponseEntity> forgetPassword(
      ForgetPasswordFormModel form,
      );

  Future<LoginModel> loginOwner(
      LoginFormModel loginFormEntity,
      );
  Future<LoginModel> signIn(
      LoginFormModel loginFormEntity,
      );
}