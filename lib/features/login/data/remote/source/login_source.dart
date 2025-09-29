import 'package:hr_wazen/features/login/data/models/login_form_model.dart';
import 'package:hr_wazen/features/login/data/models/login_model.dart';

abstract class LoginSource {
  Future<LoginModel> login(
      LoginFormModel loginFormEntity,
      );
}