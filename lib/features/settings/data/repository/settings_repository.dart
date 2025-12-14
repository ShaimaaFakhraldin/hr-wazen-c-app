import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/settings/data/models/faq_model.dart';

abstract class SettingsRepository {
  Future<Either<AppExceptions, void>> signOut(String role);

  Future<Either<AppExceptions, void>> unRegisterPushNotifications(
    String pushNotificationsRequest,
  );
  Future<Either<AppExceptions, FaqModel>> getFaqData(
      String type,
      );
}
