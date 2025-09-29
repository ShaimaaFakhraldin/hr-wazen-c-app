import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/utilities/validation.dart';
import 'package:hr_wazen/shared/widgets/app_textfield.dart';
class EmailField extends StatelessWidget {
  EmailField({required this.controller, super.key});
  final TextEditingController controller;
  bool startPhoneValidation = false;
  final FocusNode mobileNumberFocusNode = FocusNode();



  @override
  Widget build(BuildContext context) {
    return appTextField(
      paddingIcon: 13,
      hint: context.l10n.enterYourEmail,
      validator: (email) => Validation.validateEmail(value: email, context: context),

      floatingLabelBehavior: FloatingLabelBehavior.always,
      onChanged: (String? value) {
        if (value == null || value.trim().isEmpty) {
          startPhoneValidation = false;
        } else {
          startPhoneValidation = true;
        }
      },
      focusNode: mobileNumberFocusNode,
      controller: controller,
    );
  }
}

