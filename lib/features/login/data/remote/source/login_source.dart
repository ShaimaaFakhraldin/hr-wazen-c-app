
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/features/login/login.dart';

abstract class LoginSource {
  Future<ApiResponse<LoginModel>> login(
      LoginFormModel loginFormEntity,
      );
  Future<ApiResponse<dynamic>> forgetPassword(
      ForgetPasswordFormModel form,
      );
}