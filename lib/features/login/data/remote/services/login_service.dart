import 'package:dio/dio.dart';
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/features/login/login.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'login_service.g.dart';
@RestApi()
@injectable
abstract class LoginService{
  @factoryMethod
  factory LoginService(Dio dio) = _LoginService;

  @POST(LoginEndPoints.loginUrl)
  Future<ApiResponse<LoginModel>> login(@Body() LoginFormModel loginFormEntity);

  @POST(LoginEndPoints.forgetPasswordUrl)
  Future<ApiResponse<dynamic>> forgetPassword(@Body()
  ForgetPasswordFormModel form);
}
