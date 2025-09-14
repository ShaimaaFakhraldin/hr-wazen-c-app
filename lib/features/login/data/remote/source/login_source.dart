import 'package:hr_wazen/features/login/data/models/login_entity.dart';
import 'package:hr_wazen/features/login/data/models/login_form_entity.dart';

abstract class LoginSource {
  Future<LoginEntity> login(
      LoginFormEntity loginFormEntity,
      );
}