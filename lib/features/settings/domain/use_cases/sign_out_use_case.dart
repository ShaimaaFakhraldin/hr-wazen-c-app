import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/settings/settings.dart';
import 'package:injectable/injectable.dart';

@injectable
class SignOutUseCase {
  SignOutUseCase(this._settingsRepository);

  final SettingsRepository _settingsRepository;

  Future<Either<AppExceptions, void>> execute(String role) {
    return _settingsRepository.signOut(role);
  }
}
