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

  static Future<void> showPasswordDialog(
      BuildContext context, {
        required Future<void> Function(String password) onSubmit,
      }) {
    final controller = TextEditingController();
    bool isLoading = false;

    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('تأكيد الهوية'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: controller,
                    obscureText: true,
                    enabled: !isLoading,
                    decoration: const InputDecoration(
                      labelText: 'كلمة المرور',
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: isLoading ? null : () => Navigator.pop(context),
                  child: const Text('إلغاء'),
                ),
                ElevatedButton(
                  onPressed: isLoading
                      ? null
                      : () async {
                    final password = controller.text.trim();
                    if (password.isEmpty) return;

                    setState(() => isLoading = true); // بدء التحميل

                    try {
                      await onSubmit(password);
                      // إذا نجحت العملية، نغلق الديالوج
                      if (context.mounted) Navigator.pop(context);
                    } finally {
                      // في حال حدوث خطأ، نوقف التحميل لنسمح بالمحاولة مرة أخرى
                      if (context.mounted) {
                        setState(() => isLoading = false);
                      }
                    }
                  },
                  child: isLoading
                      ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                      : const Text('تأكيد'),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
