import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/login/data/models/login_form_model.dart';
import 'package:hr_wazen/features/login/data/models/login_model.dart';

abstract class LoginRepository {

  Future<Either<AppExceptions, LoginModel>>
login(LoginFormModel loginFormEntity);
}