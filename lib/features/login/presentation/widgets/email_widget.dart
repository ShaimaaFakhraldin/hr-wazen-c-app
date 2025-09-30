import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/utilities/validation.dart';
import 'package:hr_wazen/shared/input_fields/input_field.dart';
import 'package:hr_wazen/shared/widgets/app_textfield.dart';

class EmailField extends StatelessWidget {
  const EmailField({required this.controller, super.key});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return InputField(
      hint: context.l10n.enterYourEmail,
      validator: (email) =>
          Validation.validateEmail(value: email, context: context),
      floatingLabelBehavior: FloatingLabelBehavior.always,
      controller: controller,
    );
  }
}
