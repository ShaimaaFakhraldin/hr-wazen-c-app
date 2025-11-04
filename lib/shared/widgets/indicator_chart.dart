import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/core/ext/theme_ext.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class IndicatorChart extends StatelessWidget {
  const IndicatorChart({
    required this.color,
    required this.title,
    required this.value,
     this.img, super.key,
  });

  final Color color;
  final String title;
  final String value;
  final String? img;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // The small colored line
        Container(
          width: 25,
          height: 6,
          margin: const EdgeInsets.only(top: 10),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 6),
        // The texts
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: context.labelMedium?.copyWith(
                fontSize: 14,
              //  color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Text(
                  value,
                  style: context.labelMedium?.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                   // color: Colors.black,
                  ),
                ),
              SizedBox(width: 2,),
              if(img !=null) ...[
                SvgPicture.asset(
                 img!,
                  width: 15,
                  height: 15,
                  colorFilter: ColorFilter.mode(context.onSurface, BlendMode.srcIn),
                ),
              ]
              ],
            ),
          ],
        ),
      ],
    );
  }
}
