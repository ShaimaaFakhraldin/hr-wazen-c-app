import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/core/core.dart';

class IconCustomButton extends StatelessWidget {
  const IconCustomButton({
    required this.onTap,
    required this.svgIconPath,
    super.key,
  });

  final GestureTapCallback onTap;
  final String svgIconPath;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 40,
        width: 40,
        padding: const EdgeInsets.all(10),
        clipBehavior: Clip.antiAlias,
        decoration: ShapeDecoration(
          shape: RoundedRectangleBorder(
            side: const BorderSide(
              color: Color(0x59CACADB),
            ),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: SvgPicture.asset(
          svgIconPath,
          colorFilter: ColorFilter.mode(
            context.onSurface,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
