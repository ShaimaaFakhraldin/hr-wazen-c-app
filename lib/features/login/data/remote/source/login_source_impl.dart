

import 'package:hr_wazen/features/login/data/models/login_entity.dart';
import 'package:hr_wazen/features/login/data/models/login_form_entity.dart';
import 'package:hr_wazen/features/login/data/remote/services/login_service.dart';
import 'package:hr_wazen/features/login/data/remote/source/login_source.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: LoginSource)
 class LoginSourceImpl implements LoginSource{
LoginSourceImpl(this._loginService);
final LoginService _loginService;

 @override
 Future<LoginEntity> login(
    LoginFormEntity loginFormEntity,
    ){
   return _loginService.login(loginFormEntity);
 }
}
