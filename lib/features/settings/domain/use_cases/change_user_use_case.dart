
import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/login/data/models/login_model.dart';
import 'package:hr_wazen/features/settings/settings.dart';
import 'package:injectable/injectable.dart';

@injectable
class ChangeUserUseCase {
  const ChangeUserUseCase(this._settingsRepository);

  final SettingsRepository _settingsRepository;
  Future<Either<AppExceptions,  LoginModel>> execute({
    required   ChangeUserFormModel form,
  }) {
    return _settingsRepository.changeUser(form);
  }
}
