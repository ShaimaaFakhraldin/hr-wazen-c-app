import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/shared/input_fields/input_field.dart';

class ProfileInputField extends StatelessWidget {
  const ProfileInputField({
    required this.label, required this.hint, required this.controller, super.key,
    this.icon,
    this.onChanged, this.focusNode, this.readOnly, this.color,
  });
  final String label;
  final String hint;
  final String? icon;
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final FocusNode? focusNode;
  final bool? readOnly;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return InputField(
          hint: hint,
      label: label,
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
                  colorFilter: color != null
                      ? ColorFilter.mode(color!, BlendMode.srcIn)
                      : null,
              ),
            ),
          )
              : null,

          enableEdit: false,
          controller: controller,
         enabledBorderColor: AppColors.borderContainer,
         // focusNode: focusNode
    );
  }

}
