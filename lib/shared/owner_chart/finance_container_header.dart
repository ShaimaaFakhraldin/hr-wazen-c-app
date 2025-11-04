import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';

class SectionTitleContainerHeader extends StatelessWidget {
  const SectionTitleContainerHeader({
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
              style: context.labelMedium?.copyWith(fontSize: 18,
                  fontWeight: FontWeight.w700)
              ,overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: AppDimens.eL),
            Text(
              subtitle,
              style: context.labelMedium?.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Colors.grey,overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const Spacer(),
        if (widget != null) widget!,
      ],
    );
  }
}
