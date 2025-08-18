import 'package:flutter/material.dart';
import 'package:hr_wazen/shared/widgets/app_textfield.dart';

class ProfileInputField extends StatelessWidget {
  const ProfileInputField({
    required this.label, required this.hint, required this.controller, super.key,
    this.icon,
    this.onChanged, this.focusNode,
  });
  final String label;
  final String hint;
  final String? icon;
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF262422),
            fontSize: 14,
            fontWeight: FontWeight.w500,
            height: 1.20,
            letterSpacing: 0.03,
          ),
        ),
        const SizedBox(height: 10),
        appTextField(
          paddingIcon: 13,
          hint: hint,
          //hintStyle: const TextStyle(color: Color(0xffABABAB), fontSize: 14),
          image: icon,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          onChanged: onChanged,
          controller: controller,
          focusNode: focusNode
        ),
      ],
    );
  }

}
