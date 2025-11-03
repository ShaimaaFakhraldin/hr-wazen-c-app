import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/chart_data_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/document_container_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/owner_chart/finance_container_header.dart';
import 'package:hr_wazen/shared/owner_chart/home_chart_scetion.dart';
import 'package:hr_wazen/shared/widgets/indicator_chart.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
class CreditsWidget extends StatelessWidget {
  const CreditsWidget({super.key});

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
                  title: 'مستندات مقبولة',
                  value: '156',
                ),
                SizedBox(
                  height: 20,
                ),
                IndicatorChart(
                  color: Color(0xFFFFA726), // Orange for استثمار
                  title: 'مستندات معلقة',
                  value: '15,190',
                ),
                SizedBox(
                  height: 20,
                ),
                IndicatorChart(
                  color: Color(0xFFE57373), // Red for أخرى
                  title: 'مستندات مرفوضة',
                  value: '15,190',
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
                textStyle:  context.labelSmall!.copyWith(
                  color: context.adaptiveText,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                cornerStyle: CornerStyle.bothFlat,
              ),
            ),
          ],
        ),
        SizedBox(
          height: 30,
        ),
        FinancialContainerHeader(
          title: 'آخر المستندات',
          subtitle: 'تعرّف على آخر المراجعات ',
          widget: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: context.adaptiveBackground,
                  border: Border.all(color: context.shimmerBase),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    Assets.svg.icSearch.path,
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      context.onSurface,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: 10,
              ),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                    color: context.adaptiveBackground,
                    border: Border.all(color: context.shimmerBase),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    Assets.svg.icSort.path,
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      context.onSurface,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 15,
        ),
        ListView.separated(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: 2,
          itemBuilder: (context, index) {
            return DocumentCard(
              documentNumber: '8583920#',
              documentType: ' مشتريات',
              createdBy: ' أحمد حسام',
              status: 'قيد المراجعة',
              statusColor: Color(0xffFFBF1A),
              onMorePressed: () {},
            );
          },
          separatorBuilder: (BuildContext context, int index) => SizedBox(
            height: 6,
          ),
        ),
      ],
    );
  }
}
