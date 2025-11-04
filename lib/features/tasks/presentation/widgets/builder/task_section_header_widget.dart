import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/shared/project/directional_svg.dart';

class TaskSectionHeader extends StatelessWidget {
  const TaskSectionHeader({
    required this.iconPath,
    required this.title,
    required this.isLoading,
    this.withDirectionalSvg = true,
    this.isWhiteColor = false,
    super.key,
  });

  final String iconPath;
  final bool withDirectionalSvg;
  final String title;
  final bool isLoading;
  final bool isWhiteColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(end: 8),
          child: withDirectionalSvg
              ? DirectionalSvg(
                  assetName: iconPath,
                  size: 19,
                  colorFilter: isLoading
                      ? ColorFilter.mode(
                          context.shimmerColor,
                          BlendMode.srcIn,
                        )
                      : isWhiteColor
                      ? const ColorFilter.mode(
                          Colors.white,
                          BlendMode.srcIn,
                        )
                      : null,
                )
              : SvgPicture.asset(
                  iconPath,
                  width: 19,
                  height: 19,
                  colorFilter: isLoading
                      ? ColorFilter.mode(
                          context.shimmerColor,
                          BlendMode.srcIn,
                        )
                      : isWhiteColor
                      ? const ColorFilter.mode(
                          Colors.white,
                          BlendMode.srcIn,
                        )
                      : null,
                ),
        ),
        Expanded(
          child: Text(
            title,
            style: context.labelMedium?.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
