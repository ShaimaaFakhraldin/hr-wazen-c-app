import 'package:flutter/material.dart';

class FinancialContainerHeader extends StatelessWidget {
  const FinancialContainerHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.widget,
  });

  final String title;
  final String subtitle;
  final Widget? widget;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Left titles
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        const Spacer(),
        // Right-side widget (icon/dropdown/custom)
        if (widget != null) widget!,
      ],
    );
  }
}
