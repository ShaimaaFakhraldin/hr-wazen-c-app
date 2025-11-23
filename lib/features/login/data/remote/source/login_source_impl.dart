import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/features/login/login.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: LoginSource)
 class LoginSourceImpl implements LoginSource{
LoginSourceImpl(this._loginService);
final LoginService _loginService;

 @override
 Future<LoginModel> login(
    LoginFormModel loginFormEntity,
    ){
   return _loginService.login(loginFormEntity);
 }

@override
Future<ApiResponse<dynamic>> forgetPassword(
    ForgetPasswordFormModel formEntity,
    ){
  return _loginService.forgetPassword(formEntity);
}
@override
Future<OwnerLoginModel> loginOwner(
    LoginFormModel loginFormEntity,
    ){
  return _loginService.loginOwner(loginFormEntity);
}
}
