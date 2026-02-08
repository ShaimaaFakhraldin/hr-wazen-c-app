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

 static  Future<void> showPasswordDialog(
      BuildContext context, {
        required Future<void> Function(String password) onSubmit,
      })
  {
    final controller = TextEditingController();

    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text('تأكيد الهوية'),
          content: TextField(
            controller: controller,
            obscureText: true,
            decoration: const InputDecoration(
              labelText: 'كلمة المرور',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () async {
                final password = controller.text.trim();
                if (password.isEmpty) return;

                Navigator.pop(context);
                await onSubmit(password);
              },
              child: const Text('تأكيد'),
            ),
          ],
        );
      },
    );
  }
}
