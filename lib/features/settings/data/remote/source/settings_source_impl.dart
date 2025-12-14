import 'package:hr_wazen/features/settings/data/models/faq_model.dart';
import 'package:hr_wazen/features/settings/settings.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SettingsSource)
class SettingsSourceImpl implements SettingsSource {
  SettingsSourceImpl(this._settingsService);

  final SettingsService _settingsService;

  @override
  Future<void> signOut(String role) {
    return _settingsService.signOut(role);
  }

  @override
  Future<void> unRegisterPushNotifications(String pushNotificationsRequest) {
    return _settingsService.unRegisterPushNotifications(
      pushNotificationsRequest,
    );
  }

  @override
  Future<FaqModel> getFaqData(String type) async {
    return _settingsService.getFaqData(type);
  }
}
