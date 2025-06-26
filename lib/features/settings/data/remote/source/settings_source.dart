abstract class SettingsSource {
  Future<void> signOut();

  Future<void> unRegisterPushNotifications(String pushNotificationsRequest);
}
