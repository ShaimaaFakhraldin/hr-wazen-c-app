import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hr_wazen/shared/input_fields/input_field.dart';

class ProfileInputField extends StatelessWidget {
  const ProfileInputField({
    required this.label,
    required this.hint,
    required this.controller,
    super.key,
    this.icon,
    this.onChanged,
    this.focusNode,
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
        const SizedBox(height: 10),
        InputField(
          label: label,
          prefix: Container(
            padding: const EdgeInsets.all(15),
            height: 18,
            width: 18,
            child: SvgPicture.asset(icon ?? ""),
          ),
          controller: controller,
        ),
      ],
    );
  }
}
