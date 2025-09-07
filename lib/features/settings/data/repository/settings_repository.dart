import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';

abstract class SettingsRepository {
  Future<Either<AppExceptions, void>> signOut();

  Future<Either<AppExceptions, void>> unRegisterPushNotifications(
    String pushNotificationsRequest,
  );
}
