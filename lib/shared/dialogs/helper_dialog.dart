import 'package:app_settings/app_settings.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/core/l10n/l10n.dart';
import 'package:hr_wazen/shared/shared.dart';

class HelperDialog {
  static Future<void> openSettingAlert(BuildContext context) {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomAlertDialog(
          isDismissible: true,
          title: context.l10n.loginWithBiometric,
          description: context.l10n.biometricsNotEnableFromDevice,
          onConfirm: () =>
              AppSettings.openAppSettings(type: AppSettingsType.security),
          onCancel: () {
            Navigator.pop(context);
          },
          confirmText: context.l10n.openSetting,
        );
      },
    );
  }
}
