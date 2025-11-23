
import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/login/login.dart';
import 'package:injectable/injectable.dart';

@injectable
class OwnerLoginUseCase {
  const OwnerLoginUseCase(this._loginRepository);

  final LoginRepository _loginRepository;

  Future<Either<AppExceptions,  OwnerLoginModel>> execute({
    required LoginFormModel loginForm,
  }) {
    return _loginRepository.loginOwner(loginForm);
  }
}
