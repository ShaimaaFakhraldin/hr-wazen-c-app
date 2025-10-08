import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/shared/input_fields/input_field.dart';

class ProfileInputField extends StatelessWidget {
  const ProfileInputField({
    required this.label, required this.hint, required this.controller, super.key,
    this.icon,
    this.onChanged, this.focusNode, this.readOnly,
  });
  final String label;
  final String hint;
  final String? icon;
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final FocusNode? focusNode;
  final bool? readOnly;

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
        InputField(
          hint: hint,
          readOnly: readOnly ?? false,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          onChanged: onChanged,
          prefix: icon != null
              ? Padding(
            padding: const EdgeInsets.only(left: 12, right: 10), // adjust as needed
            child: SizedBox(
              width: 10, // smaller width
              height: 10, // smaller height
              child: SvgPicture.asset(
                icon!,
                fit: BoxFit.contain,
              ),
            ),
          )
              : null,

          enableEdit: false,
          controller: controller,
         enabledBorderColor: AppColors.borderContainer,
         // focusNode: focusNode
        ),
      ],
    );
  }

}
