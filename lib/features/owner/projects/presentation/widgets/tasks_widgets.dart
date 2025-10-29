import 'package:flutter/material.dart';
import 'package:hr_wazen/core/data/models/chart_data_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/finance_container_header.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/home_chart_scetion.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/widgets/indicator_chart.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class TasksWidget extends StatelessWidget {
  const TasksWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [


        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IndicatorChart(
                  color: Color(0xFF3CBAB3), // Teal for مبيعات
                  title: 'مكتملة',
                  value: '15,190',
                  img: '',
                ),
                SizedBox(
                  height: 20,
                ),
                IndicatorChart(
                  color: Color(0xFFFFA726), // Orange for استثمار
                  title: 'قيد التنفيذ',
                  value: '13,020',
                  img: '',
                ),
                SizedBox(
                  height: 20,
                ),
                IndicatorChart(
                  color: Color(0xFFE57373), // Red for أخرى
                  title: 'معلقة',
                  value: '2,190',
                  img: '',
                ),
              ],
            ),
            //  SizedBox(width: 10,),
            SizedBox(
              height: 175,
              width: 175,
              child: CircularChart(
                data: [
                  ChartData('مبيعات', 15190, Color(0xFF3CBAB3)),
                  ChartData('استثمار', 13020, Color(0xFFFFA726)),
                  ChartData('أخرى', 2590, Color(0xFFE57373)),
                ],
                centerText: '65%',
                innerRadius: '65%',
                cornerStyle: CornerStyle.bothFlat,
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 30,
        ),
        FinancialContainerHeader(
          title: 'المهام',
          subtitle: 'تعرّف على تفاصيل مشاريع شركتك',
          widget: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: const Color(0xffCBCBDC)),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child:
                  Assets.svg.calendar.svg(
                    width: 24,
                    height: 24,
                  ),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: const Color(0xffCBCBDC)),
                  borderRadius:  BorderRadius.circular(10),
                ),
                child:   Center(
                  child: Assets.svg.icSort.svg(
                    width: 24,
                    height: 24,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
