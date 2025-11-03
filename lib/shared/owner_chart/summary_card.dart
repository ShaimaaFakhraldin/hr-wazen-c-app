import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
Widget buildSummaryCard({
  required String title,
  required String value,
  required Color color,
   bool?  svgPic,
  required BuildContext context
}) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
    decoration: BoxDecoration(
      color: context.isDarkMode ? const Color(0xff0D0D0D) : context.cardColor,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: color.withValues(alpha: 0.2), width: 1),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.grey,)),
        const SizedBox(height: 10),
        Row(
          children: [
            Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            SizedBox(width: 5),
            if (svgPic ?? true) SvgPicture.asset(Assets.svg.icSar.path, height: 28,colorFilter: ColorFilter.mode(context.onSurface, BlendMode.srcIn, )),
          ],
        ),
      ],
    ),
  );
}