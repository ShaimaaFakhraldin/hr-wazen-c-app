import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/chart_data_model.dart';
import 'package:hr_wazen/features/timeline/presentation/widgets/finance_container_header.dart';
import 'package:hr_wazen/features/timeline/presentation/widgets/home_chart_scetion.dart';
import 'package:hr_wazen/features/timeline/presentation/widgets/summary_card.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/widgets/date_selector_widget.dart';
import 'package:hr_wazen/shared/widgets/indicator_chart.dart';
import 'package:intl/intl.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class FinanceHomeWidget extends StatefulWidget {
  const FinanceHomeWidget({super.key});

  @override
  State<FinanceHomeWidget> createState() => _FinanceHomeWidgetState();

}


class _FinanceHomeWidgetState extends State<FinanceHomeWidget> {
  DateTime _focusedDay = DateTime.now();
  int selectedYear = DateTime.now().year;
  DateTime? _selectedDay;
  bool _showCalendar = false;
  int selectedTabIndex = 0;
  // Fake data for the last 6 months
  final List<TimeSeriesData> data2 = [
    TimeSeriesData(DateTime(2025, 7), 30),
    TimeSeriesData(DateTime(2025, 8), 45),
    TimeSeriesData(DateTime(2025, 9), 25),
    TimeSeriesData(DateTime(2025, 10), 35),
    TimeSeriesData(DateTime(2025, 11), 28),
    TimeSeriesData(DateTime(2025, 12), 50),
  ];

  final List<TimeSeriesData> data1 = [
    TimeSeriesData(DateTime(2025, 7), 20),
    TimeSeriesData(DateTime(2025, 8), 35),
    TimeSeriesData(DateTime(2025, 9), 40),
    TimeSeriesData(DateTime(2025, 10), 22),
    TimeSeriesData(DateTime(2025, 11), 18),
    TimeSeriesData(DateTime(2025, 12), 45),
  ];
  @override
  Widget build(BuildContext context) {
    final years = List<int>.generate(10, (index) => 2020 + index);
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      child: Column(
        children: [
          Row(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: buildSummaryCard(
                 title:  'إجمالي الإيرادات',
                  value: '4,475,739',
                  color: ThemeColors.primary,
                ),
              ),
              const SizedBox(
                width: 9,
              ),
              Expanded(
                child: buildSummaryCard(
                  title: 'إجمالي المصروفات',
                  value: '8,000,000',
                  color: ThemeColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedTabIndex = 0;
                  });
                },
                child: Text(
                  'الدخل',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: selectedTabIndex == 0 ? Colors.black : Colors.grey,
                  ),
                ),
              ),
              const SizedBox(width: 20),
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedTabIndex = 1;
                  });
                },
                child: Text(
                  'المصروفات',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: selectedTabIndex == 1 ? Colors.black : Colors.grey,
                  ),
                ),
              ),
              const Spacer(),
              _buildCalendarHeader(context),
            ],
          ),

          if (_showCalendar) _buildFullWidthCalendar(),
          const SizedBox(height: 16),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            transitionBuilder: (child, anim) =>
                FadeTransition(opacity: anim, child: child),
            child: selectedTabIndex == 0
                ? Column(
              key: const ValueKey('incomeSection'),
              children: [
                const SizedBox(
                  height: 250,
                  width: 250,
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
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    IndicatorChart(
                      color: Color(0xFF3CBAB3), // Teal for مبيعات
                      title: 'مبيعات',
                      value: '15,190',
                      img: Assets.svg.icSar.path,
                    ),
                    IndicatorChart(
                      color: Color(0xFFFFA726), // Orange for استثمار
                      title: 'استثمار',
                      value: '13,020',
                      img: Assets.svg.icSar.path,
                    ),
                    IndicatorChart(
                      color: Color(0xFFE57373), // Red for أخرى
                      title: 'أخرى',
                      value: '2,590',
                      img: Assets.svg.icSar.path,
                    ),
                  ],
                ),
              ],
            )
                : Column(
              key: const ValueKey('expensesSection'),
              children: [
                const SizedBox(
                  height: 250,
                  width: 250,
                  child: CircularChart(
                    data: [
                      ChartData('رواتب', 7500, Color(0xFF3F51B5)),
                      ChartData('إيجارات', 4500, Color(0xFFFF7043)),
                      ChartData('خدمات', 2200, Color(0xFF8BC34A)),
                    ],
                    centerText: '35%',
                    innerRadius: '65%',
                    cornerStyle: CornerStyle.bothFlat,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    IndicatorChart(
                      color: Color(0xFF3F51B5),
                      title: 'رواتب',
                      value: '7,500',
                      img: Assets.svg.icSar.path,
                    ),
                    IndicatorChart(
                      color: Color(0xFFFF7043),
                      title: 'إيجارات',
                      value: '4,500',
                      img: Assets.svg.icSar.path,
                    ),
                    IndicatorChart(
                      color: Color(0xFF8BC34A),
                      title: 'خدمات',
                      value: '2,200',
                      img: Assets.svg.icSar.path,
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),
          FinancialContainerHeader(title: 'الصحة المالية', subtitle: 'ملخص النمو لاخر 6 أشهر',widget: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              border: Border.all(color: context.primary, width: 1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: DropdownButton<int>(
              value: selectedYear,
              icon: Icon(
                Icons.keyboard_arrow_down,
                color: context.primary,
              ),
              underline: const SizedBox(), // removes default underline
              isDense: true,
              items: years.map((year) {
                return DropdownMenuItem<int>(
                  value: year,
                  child: Text(
                    '$year',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedYear = value;
                  });
                }
              },
            ),
          ),),
          const SizedBox(
            height: 20,
          ),
          AspectRatio(
            aspectRatio: 1.3,

            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: SfCartesianChart(
                  enableSideBySideSeriesPlacement: false,
                  plotAreaBorderWidth: 0,
                  primaryXAxis: DateTimeAxis(
                    intervalType: DateTimeIntervalType.months,
                    maximumLabels: 12,
                    dateFormat: DateFormat.MMM('ar'),
                    axisLine: const AxisLine(width: 0, color: Colors.transparent),
                    majorGridLines: const MajorGridLines(width: 0.5,color: Colors.grey,dashArray: [9,8]),
                    labelStyle: const TextStyle(fontSize: 14),
                    plotBands: <PlotBand>[
                      // Vertical dashed line for November
                      PlotBand(
                        isVisible: true,
                        start: DateTime(2025, 11, 1),
                        end: DateTime(2025, 11, 1),
                        borderColor: Colors.teal,
                        borderWidth: 2,
                        dashArray: const <double>[0, 0],
                      ),
                    ],
                  ),
                  primaryYAxis: NumericAxis(isVisible: false),

                  // ✳️ Smoother, cleaner spline areas
                  series: <CartesianSeries>[
                    SplineAreaSeries<TimeSeriesData, DateTime>(
                      dataSource: data1,
                      xValueMapper: (data, _) => data.date,
                      yValueMapper: (data, _) => data.value,
                      borderColor: const Color(0xFFE91E63),
                      borderWidth: 2.5,
                      splineType: SplineType.cardinal,
                      cardinalSplineTension: 0.5,
                      opacity: 0.3,
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFFE91E63).withOpacity(0.7),
                          const Color(0xFFE91E63).withOpacity(0.01),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    SplineAreaSeries<TimeSeriesData, DateTime>(
                      dataSource: data2,
                      xValueMapper: (data, _) => data.date,
                      yValueMapper: (data, _) => data.value,
                      borderColor: const Color(0xFF009688),
                      borderWidth: 2,
                      splineType: SplineType.cardinal,
                      cardinalSplineTension: 0.5,
                      opacity: 0.5,
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFF009688).withOpacity(1),
                          const Color(0xFF009688).withOpacity(0.08),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),

                  ],

                  // Circle annotation at November bottom
                  annotations: <CartesianChartAnnotation>[
                    CartesianChartAnnotation(
                      widget: const CircleAvatar(
                        radius: 5,
                        backgroundColor: Color(0xFF009688),
                      ),
                      coordinateUnit: CoordinateUnit.point,
                      x: DateTime(2025, 11, 1),
                      y: 0,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarHeader(BuildContext context) {
    final formattedMonthYear = DateFormat(
      'MMM yyyy',
      context.l10n.localeName,
    ).format(_focusedDay);
    return InkWell(
      onTap: () {
        setState(() {
          _showCalendar = !_showCalendar;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: ShapeDecoration(
          shape: RoundedRectangleBorder(
            side: const BorderSide(
              color: Color(0x59E4E4FA),
            ),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Row(
          children: [
            Icon(Icons.keyboard_arrow_down, color: context.primary),
            const SizedBox(width: 4),
            Text(
              formattedMonthYear,
              style: TextStyle(
                color: context.primary,
                fontSize: AppDimens.x3s,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFullWidthCalendar() {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: DateSelectorWidget(
        showHeaderOnly: true,
        mainColor: context.primary,
        lange: context.l10n.localeName,
        events: const [],
        eventDateKey: '',
        eventsColorList: [],
        selectedDate: _selectedDay ?? DateTime.now(),
        onDateSelected: (date, focusedDay) {
          setState(() {
            _selectedDay = date;
            _focusedDay = focusedDay;
          });
          //widget.onDateSelected(date, focusedDay);
        },
      ),
    );
  }



}


