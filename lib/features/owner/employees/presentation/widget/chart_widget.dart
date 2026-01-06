import 'package:flutter/cupertino.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/chart_data_model.dart';
import 'package:hr_wazen/features/owner/employees/data/models/attendence_rate_model.dart';
import 'package:hr_wazen/features/owner/employees/presentation/widget/employee_container_widget.dart';
import 'package:hr_wazen/shared/owner_chart/home_chart_scetion.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

Widget chartWidget(bool isRateLoading , AttendenceRateModelData? reportDetails){
  return Center(
    child: SizedBox(
      height: 250,
      width: double.infinity,
     // width: 250,
      child: Builder(
        builder: (context) {
          if (isRateLoading) {
            return circularChartPlaceholder(
              context,
            );
          }

          final attendance =
          (reportDetails?.attendancePercentage ?? 0)
              .toDouble();
          final vacation =
          (reportDetails?.vacationPercentage ?? 0)
              .toDouble();
          final absent =
          (reportDetails?.absentPercentage ?? 0)
              .toDouble();

          final hasData =
              attendance > 0 || vacation > 0 || absent > 0;

          if (!hasData) {
            return  Center(
              child: Text(
                context.l10n.noDataAvailable,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            );
          }

          final maxValue = [
            attendance,
            vacation,
            absent,
          ].reduce((a, b) => a > b ? a : b);

          return CircularChart(
            data: [
              ChartData(
                'حضور',
                fixSmall(attendance),
                const Color(0xFF3CBAB3),
              ),
              ChartData(
                'إجازات',
                fixSmall(vacation),
                const Color(0xFFFFA726),
              ),
              ChartData(
                'غياب',
                fixSmall(absent),
                const Color(0xFFE57373),
              ),
            ],
            centerText: "${maxValue.toStringAsFixed(0)}%",
            innerRadius: '65%',
            textStyle: context.labelSmall!.copyWith(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
            cornerStyle: CornerStyle.bothFlat,
          );
        },
      ),
    ),
  );
}