import 'package:flutter/cupertino.dart';
import 'package:hr_wazen/features/owner/employees/data/models/attendence_rate_model.dart';
import 'package:hr_wazen/shared/widgets/indicator_chart.dart';

Widget ChartDetailsWidget( AttendenceRateModelData? reportDetails){
 return Row(
    mainAxisAlignment: MainAxisAlignment.spaceAround,
    children: [
      IndicatorChart(
        color: const Color(0xFF3CBAB3),
        title: 'حضور',
        value:
        "${reportDetails?.activeEmployeesCount ?? 0}",
      ),
      IndicatorChart(
        color: const Color(0xFFFFA726),
        title: 'إجازات',
        value: "${reportDetails?.vacationCount ?? 0}",
      ),
      IndicatorChart(
        color: const Color(0xFFE57373),
        title: 'غياب',
        value: "${reportDetails?.absentCount ?? 0}",
      ),
    ],
  );
}