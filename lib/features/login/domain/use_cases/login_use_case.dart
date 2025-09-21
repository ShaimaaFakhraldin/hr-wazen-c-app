
import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/login/data/models/login_entity.dart';
import 'package:hr_wazen/features/login/data/models/login_form_entity.dart';
import 'package:hr_wazen/features/login/data/repository/login_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoginUseCase {
  const LoginUseCase(this._loginRepository);

  final LoginRepository _loginRepository;

  Future<Either<AppExceptions, LoginEntity>> execute({
    required LoginFormEntity loginForm,
  }) {
    return _loginRepository.login(loginForm);
  }
}