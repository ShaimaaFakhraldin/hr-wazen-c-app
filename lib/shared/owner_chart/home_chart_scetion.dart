// import 'package:flutter/material.dart';
// import 'package:hr_wazen/core/data/models/chart_data_model.dart';
// import 'package:syncfusion_flutter_charts/charts.dart';
// Widget circualrChart(){
//   return SfCircularChart(
//     margin: EdgeInsets.zero,
//     annotations: [
//       CircularChartAnnotation(
//         widget: Builder(
//           builder: (context) {
//             return const Text(
//               '65%',
//               style: TextStyle(
//                 fontSize: 28,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black87,
//               ),
//             );
//           },
//         ),
//       ),
//     ],
//     series: <DoughnutSeries<ChartData, String>>[
//       DoughnutSeries<ChartData, String>(
//         // startAngle: 270,
//         // endAngle: 630,
//         innerRadius: '70%',
//         radius: '100%',
//         explode: false,
//         dataSource: const [
//           ChartData('مبيعات', 15190, Color(0xFF3CBAB3)),
//           ChartData('استثمار', 13020, Color(0xFFFFA726)),
//           ChartData('أخرى', 2590, Color(0xFFE57373)),
//         ],
//         xValueMapper: (ChartData data, _) => data.title,
//         yValueMapper: (ChartData data, _) => data.value,
//         pointColorMapper: (ChartData data, _) => data.color,
//
//         // 🔹 Make the largest value thicker (bigger radius)
//         pointRadiusMapper: (ChartData data, _) {
//           final maxValue = [
//             15190,
//             13020,
//             2590,
//           ].reduce((a, b) => a > b ? a : b);
//           return data.value == maxValue ? '100%' : '95%';
//         },
//         cornerStyle: CornerStyle.bothFlat,
//       ),
//     ],
//   );
// }

import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:hr_wazen/core/data/models/chart_data_model.dart';

class CircularChart extends StatelessWidget {
  const CircularChart({
    super.key,
    required this.data,
    this.centerText,
    this.innerRadius = '70%',
    this.outerRadius = '100%',
    this.cornerStyle = CornerStyle.bothFlat,
    this.startAngle,
    this.endAngle,
    this.textStyle = const TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.bold,
      color: Colors.black87,
    ),
  });

  /// The chart data
  final List<ChartData> data;

  /// The text shown in the center
  final String? centerText;

  /// Inner radius of the doughnut (default 70%)
  final String innerRadius;

  /// Outer radius of the doughnut (default 100%)
  final String outerRadius;

  /// Style of the segment corners
  final CornerStyle cornerStyle;

  /// Optional start angle
  final int? startAngle;

  /// Optional end angle
  final int? endAngle;

  /// Style of the center text
  final TextStyle textStyle;

  @override
  Widget build(BuildContext context) {
    // Find the largest value for highlighting
    final maxValue = data.map((e) => e.value).reduce((a, b) => a > b ? a : b);

    return SfCircularChart(
      margin: EdgeInsets.zero,
      annotations: centerText != null
          ? [
        CircularChartAnnotation(
          widget: Text(centerText!, style: textStyle),
        ),
      ]
          : null,
      series: <DoughnutSeries<ChartData, String>>[
        DoughnutSeries<ChartData, String>(
          dataSource: data,
          xValueMapper: (ChartData d, _) => d.title,
          yValueMapper: (ChartData d, _) => d.value,
          pointColorMapper: (ChartData d, _) => d.color,
          innerRadius: innerRadius,
          radius: outerRadius,
          cornerStyle: cornerStyle,
          // startAngle: int.parse(startAngle.toString()),
          // endAngle: int.parse(endAngle.toString()),
          explodeAll: true,
        groupTo: 0,

          pointRadiusMapper: (ChartData d, _) =>
          d.value == maxValue ? '100%' : '95%',
        ),
      ],
    );
  }
}
double fixSmall(double value) {
  if (value <= 1) return 1; // الحد الأدنى لظهور الجزء
  return value;
}