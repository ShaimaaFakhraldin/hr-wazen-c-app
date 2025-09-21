import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/login/data/models/login_entity.dart';
import 'package:hr_wazen/features/login/data/models/login_form_entity.dart';

abstract class LoginRepository {

  Future<Either<AppExceptions, LoginEntity>>
login(LoginFormEntity loginFormEntity);
}