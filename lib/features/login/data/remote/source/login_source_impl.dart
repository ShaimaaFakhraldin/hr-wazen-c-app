import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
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
Future<GeneralApiResponseEntity> forgetPassword(
    ForgetPasswordFormModel formEntity,
    ){
  return _loginService.forgetPassword(formEntity);
}
@override
Future<LoginModel> loginOwner(
    LoginFormModel loginFormEntity,
    ){
  return _loginService.loginOwner(loginFormEntity);
}

@override
Future<LoginModel> signIn(
    LoginFormModel loginFormEntity,
    ){
  return _loginService.signIn(loginFormEntity);
}
}
