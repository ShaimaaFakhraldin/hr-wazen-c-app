
import 'package:hr_wazen/features/login/login.dart';

abstract class LoginSource {
  Future<LoginModel> login(
      LoginFormModel loginFormEntity,
      );
}