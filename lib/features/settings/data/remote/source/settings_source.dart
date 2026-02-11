import 'package:hr_wazen/features/login/data/models/login_model.dart';
import 'package:hr_wazen/features/settings/data/models/faq_model.dart';
import 'package:hr_wazen/features/settings/settings.dart';

abstract class SettingsSource {
  Future<void> signOut(String role);

  Future<void> unRegisterPushNotifications(String pushNotificationsRequest);
  Future<FaqModel> getFaqData(String type);
  Future<LoginModel> changeUser(
      ChangeUserFormModel form,
      );
}
