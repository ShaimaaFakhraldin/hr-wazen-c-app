import 'package:hr_wazen/features/settings/data/models/faq_model.dart';

abstract class SettingsSource {
  Future<void> signOut();

  Future<void> unRegisterPushNotifications(String pushNotificationsRequest);
  Future<FaqModel> getFaqData(String type);
}
