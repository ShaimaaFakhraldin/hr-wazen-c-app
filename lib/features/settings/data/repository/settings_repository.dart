import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/login/data/models/login_model.dart';
import 'package:hr_wazen/features/settings/data/models/faq_model.dart';
import 'package:hr_wazen/features/settings/settings.dart';

abstract class SettingsRepository {
  Future<Either<AppExceptions, void>> signOut(String role);

  Future<Either<AppExceptions, void>> unRegisterPushNotifications(
    String pushNotificationsRequest,
  );
  Future<Either<AppExceptions, FaqModel>> getFaqData(
      String type,
      );

  Future<Either<AppExceptions,LoginModel>> changeUser(
      ChangeUserFormModel form,
      );
}
