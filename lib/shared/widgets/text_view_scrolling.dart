import 'package:flutter/material.dart';

class TextViewScrolling extends StatelessWidget {
  const TextViewScrolling({
    required this.text,
    super.key,
    this.height = 150,
    this.padding = const EdgeInsets.all(12),
    this.backgroundColor,
    this.textStyle = const TextStyle(
      color: Color(0xFF333F51),
      fontSize: 18,
      fontFamily: 'Bahij TheSansArabic',
      fontWeight: FontWeight.bold,
      height: 1.22,
    ),
  });

  final String text;
  final double height;
  final EdgeInsetsGeometry padding;
  final Color? backgroundColor;
  final TextStyle textStyle;

  @override
  Widget build(BuildContext context) {
    final textDirection = Directionality.of(context);
    final scrollbarGap = textDirection == TextDirection.rtl
        ? const EdgeInsets.only(left: 5)
        : const EdgeInsets.only(right: 5);

    return Container(
      width: double.infinity,
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Scrollbar(
        thumbVisibility: true,
        thickness: 6.0,
        radius: const Radius.circular(8),
        // thumbColor: Colors.redAccent,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: scrollbarGap,
            child: Text(
              text,
              style: textStyle,
              softWrap: true,
              textDirection: textDirection,
            ),
          ),
        ),
      ),
    );
  }
}
