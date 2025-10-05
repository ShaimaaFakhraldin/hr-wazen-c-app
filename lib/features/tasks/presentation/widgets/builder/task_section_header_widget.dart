import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hr_wazen/shared/project/directional_svg.dart';

class TaskSectionHeader extends StatelessWidget {
  const TaskSectionHeader({
    required this.iconPath,
    required this.title,
    this.withDirectionalSvg = true,
    super.key,
  });

  final String iconPath;
  final bool withDirectionalSvg;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(end: 8),
          child: withDirectionalSvg
              ? DirectionalSvg(assetName: iconPath, size: 19)
              : SvgPicture.asset(iconPath, width: 19, height: 19),
        ),
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
