
import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/login/data/models/login_form_model.dart';
import 'package:hr_wazen/features/login/data/models/login_model.dart';
import 'package:hr_wazen/features/login/data/repository/login_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoginUseCase {
  const LoginUseCase(this._loginRepository);

  final LoginRepository _loginRepository;

  Future<Either<AppExceptions, LoginModel>> execute({
    required LoginFormModel loginForm,
  }) {
    return _loginRepository.login(loginForm);
  }
}