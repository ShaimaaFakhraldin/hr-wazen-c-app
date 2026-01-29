
import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/login/login.dart';
import 'package:injectable/injectable.dart';

@injectable
class ForgetPasswordUseCase {
  const ForgetPasswordUseCase(this._loginRepository);

  final LoginRepository _loginRepository;

  Future<Either<AppExceptions,GeneralApiResponseEntity>> execute({
    required ForgetPasswordFormModel form,
  }) {
    return _loginRepository.forgetPassword(form);
  }

}
