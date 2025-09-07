import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';

class DetailsRow extends StatelessWidget {
  const DetailsRow({required this.label, required this.value, super.key});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 2, child: Text(label, style: context.bodyMedium)),
        Expanded(flex: 3, child: Text(value, style: context.bodyMedium)),
      ],
    );
  }
}
