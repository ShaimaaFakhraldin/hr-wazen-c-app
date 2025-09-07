import 'package:flutter/cupertino.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/shared/widgets/app_button.dart';

class ConfirmButton extends StatelessWidget {
  // ✅ استقباله
  const ConfirmButton({required this.formKey, super.key});
  final GlobalKey<FormState> formKey;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      margin: const EdgeInsets.symmetric(vertical: AppDimens.x3s),
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.x3s),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppButton(
            key: UniqueKey(),
            onPressed: validateForm,
            title: 'Confirm',
          ),
        ],
      ),
    );
  }

  Future<void> validateForm() async {
    if (formKey.currentState!.validate()) {}
  }
}
