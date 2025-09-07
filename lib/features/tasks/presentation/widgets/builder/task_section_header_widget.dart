import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TaskSectionHeader extends StatelessWidget {
  const TaskSectionHeader({
    required this.iconPath,
    required this.title,
    super.key,
  });
  final String iconPath;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(end: 8),
          child: SvgPicture.asset(iconPath, width: 19, height: 19),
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
