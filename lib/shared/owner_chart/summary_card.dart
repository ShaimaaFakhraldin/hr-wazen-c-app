import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
Widget buildSummaryCard({
  required String title,
  required String value,
  required Color color,
  required bool  svgPic
}) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: color.withOpacity(0.2), width: 1),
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
            if (svgPic != false) SvgPicture.asset(Assets.svg.icSar.path, height: 28),
          ],
        ),
      ],
    ),
  );
}