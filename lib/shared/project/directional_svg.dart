import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DirectionalSvg extends StatelessWidget {
  const DirectionalSvg({
    required this.assetName,
    super.key,
    this.size,
    this.colorFilter,
  });
  final String assetName;
  final double? size;
  final ColorFilter? colorFilter;

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()
        ..scale(isRtl ? 1.0 : -1.0, 1.0), // 🔄 reversed logic
      child: SvgPicture.asset(
        assetName,
        width: size,
        height: size,
        colorFilter: colorFilter,
      ),
    );
  }
}
