import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';

class MainCardWidget extends StatelessWidget {
  const MainCardWidget({
    required this.child,
    this.padding,
    this.backgroundColor,
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final color =
        backgroundColor ??
        (context.isDarkMode ? const Color(0xff0D0D0D) : context.cardColor);
    return Container(
      margin: const EdgeInsets.all(5),
      padding:
          padding ??
          const EdgeInsets.symmetric(
            horizontal: AppDimens.fXS,
            vertical: AppDimens.fXS,
          ),
      decoration: ShapeDecoration(
        color: color,

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        shadows: const [
          BoxShadow(
            color: Color(0x269B9B9B),
            blurRadius: 5,
            spreadRadius: 1,
          ),
        ],
      ),
      child: child,
    );
  }
}
