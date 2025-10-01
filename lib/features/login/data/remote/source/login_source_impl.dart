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
}
