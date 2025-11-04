import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/build_mini_chart_widget.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/dotted_line_painter.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class BuildItemRow extends StatelessWidget {
  const BuildItemRow({
    required this.title,
    required this.value,
    required this.percent,
    required this.color,
    required this.isIncrease,
    super.key,
  });

  final String title;
  final String value;
  final int percent;
  final Color color;
  final bool isIncrease;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Label and value
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: context.titleSmall?.copyWith(
                color: context.titleSmall?.color?.withValues(alpha: 0.50),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  value,
                  style: context.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 10),
                SizedBox(
                  height: 20,
                  width: 20,
                  child: Assets.images.rayal.image(),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(width: 30),

        // Chart with dotted bottom border
        Expanded(
          child: SizedBox(
            height: 50,
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                CustomPaint(
                  size: const Size(double.infinity, 1),
                  painter: DottedLinePainter(),
                ),
                BuildMiniChartWidget(color: color),
              ],
            ),
          ),
        ),

        const SizedBox(width: 30),

        // Arrow + percentage
        Row(
          children: [
            Text(
              '$percent %',
              style: context.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 10),
            if (isIncrease)
              Assets.svg.icUpArrow.svg()
            else
              Assets.svg.icDownArrow.svg(),
          ],
        ),
      ],
    );
  }
}
