import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/settings/settings.dart';
import 'package:injectable/injectable.dart';

@injectable
class UnRegisterPushNotificationsUseCase {
  UnRegisterPushNotificationsUseCase(this._settingsRepository);

  final SettingsRepository _settingsRepository;

  Future<Either<AppExceptions, void>> execute({
    required String pushNotificationsRequest,
  }) {
    return _settingsRepository.unRegisterPushNotifications(
      pushNotificationsRequest,
    );
  }
}
