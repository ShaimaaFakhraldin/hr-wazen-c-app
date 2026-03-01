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
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Left titles
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
          //  mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: context.labelMedium?.copyWith(fontSize: 18,
                    fontWeight: FontWeight.w700)
                ,overflow: TextOverflow.ellipsis,
              ),
              // const SizedBox(height: AppDimens.eL),
              // Text(
              //   subtitle,
              //   maxLines: 2,
              //   softWrap: true,
              //   style: context.labelMedium?.copyWith(
              //     fontSize: 14,
              //     fontWeight: FontWeight.w400,
              //     color: Colors.grey,overflow: TextOverflow.ellipsis,
              //   ),
              // ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        if (widget != null) widget!,
      ],
    );
  }
}
