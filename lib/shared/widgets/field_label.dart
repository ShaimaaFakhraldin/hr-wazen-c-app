import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';

class FieldLabel extends StatelessWidget {
  const FieldLabel({
    required this.label,
    this.required = false,
    this.style,
    super.key,
  });

  final String? label;
  final bool required;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    if (label == null || label!.isEmpty) {
      return const SizedBox.shrink();
    }
    final labelStyle =
        style ?? Theme.of(context).inputDecorationTheme.labelStyle;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(text: label, style: labelStyle),
              if (required)
                TextSpan(
                  text: ' *',
                  style: labelStyle?.copyWith(color: context.error),
                ),
            ],
          ),
        ),
        const SizedBox(height: AppDimens.x6s),
      ],
    );
  }
}
