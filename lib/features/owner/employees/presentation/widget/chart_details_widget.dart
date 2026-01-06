import 'package:flutter/cupertino.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/employees/data/models/attendence_rate_model.dart';
import 'package:hr_wazen/shared/widgets/indicator_chart.dart';

Widget ChartDetailsWidget( AttendenceRateModelData? reportDetails,BuildContext context){
 return Row(
    mainAxisAlignment: MainAxisAlignment.spaceAround,
    children: [
      IndicatorChart(
        color: const Color(0xFF3CBAB3),
        title: context.l10n.attenders,
        value:
        '${reportDetails?.activeEmployeesCount ?? 0}',
      ),
      IndicatorChart(
        color: const Color(0xFFFFA726),
        title:  context.l10n.vacations,
        value: '${reportDetails?.vacationCount ?? 0}',
      ),
      IndicatorChart(
        color: const Color(0xFFE57373),
        title:  context.l10n.absent,
        value: '${reportDetails?.absentCount ?? 0}',
      ),
    ],
  );
}