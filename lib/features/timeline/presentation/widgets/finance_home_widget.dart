import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/widgets/date_selector_widget.dart';
import 'package:hr_wazen/shared/widgets/indicator_chart.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class FinanceHomeWidget extends StatefulWidget {
  const FinanceHomeWidget({super.key});

  @override
  State<FinanceHomeWidget> createState() => _FinanceHomeWidgetState();

  static PieChartSectionData _pieSection(
    double percent,
    Color color,
    String title,
    String value, {
    bool isBig = false,
  }) {
    return PieChartSectionData(
      color: color,
      value: percent,
      title: '',
      radius: isBig ? 50 : 40, // bigger radius for the big slice
      borderSide: BorderSide(
        color: Colors.transparent,
        width: 2,
      ), // slice border
      showTitle: false,
      // Rounded edges only for big slice
      //borderRadius: isBig ? BorderRadius.circular(30) : BorderRadius.zero,
    );
  }
}

class _ChartData {
  final String title;
  final double value;
  final Color color;

  const _ChartData(this.title, this.value, this.color);
}

class _FinanceHomeWidgetState extends State<FinanceHomeWidget> {
  DateTime _focusedDay = DateTime.now();
  int selectedYear = DateTime.now().year;
  DateTime? _selectedDay;
  bool _showCalendar = false;
  @override
  Widget build(BuildContext context) {
    final years = List<int>.generate(10, (index) => 2020 + index);
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      child: Column(
        children: [
          Row(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: _buildSummaryCard(
                  context,
                  'إجمالي الإيرادات',
                  '14,475,739',
                  Colors.green,
                ),
              ),
              SizedBox(
                width: 20,
              ),
              Expanded(
                child: _buildSummaryCard(
                  context,
                  'إجمالي المصروفات',
                  '8,000,000',
                  Colors.red,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Text('الدخل'),
              const SizedBox(width: 10),
              Text('المصروفات'),
              Spacer(),
              _buildCalendarHeader(context),
            ],
          ),
          if (_showCalendar) _buildFullWidthCalendar(),

          SizedBox(
            height: 250,
            width: 250,
            child: SfCircularChart(
              margin: EdgeInsets.zero,
              annotations: [
                CircularChartAnnotation(
                  widget: Builder(
                    builder: (context) {
                      // Calculate percentage dynamically
                      final data = [
                        _ChartData('مبيعات', 15190, const Color(0xFF3CBAB3)),
                        _ChartData('استثمار', 13020, const Color(0xFFFFA726)),
                        _ChartData('أخرى', 2590, const Color(0xFFE57373)),
                      ];
                      return const Text(
                        '65%',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      );
                    },
                  ),
                ),
              ],
              series: <DoughnutSeries<_ChartData, String>>[
                DoughnutSeries<_ChartData, String>(
                  // startAngle: 270,
                  // endAngle: 630,
                  innerRadius: '70%',
                  radius: '100%',
                  explode: false,
                  dataSource: const [
                    _ChartData('مبيعات', 15190, Color(0xFF3CBAB3)),
                    _ChartData('استثمار', 13020, Color(0xFFFFA726)),
                    _ChartData('أخرى', 2590, Color(0xFFE57373)),
                  ],
                  xValueMapper: (_ChartData data, _) => data.title,
                  yValueMapper: (_ChartData data, _) => data.value,
                  pointColorMapper: (_ChartData data, _) => data.color,

                  // 🔹 Make the largest value thicker (bigger radius)
                  pointRadiusMapper: (_ChartData data, _) {
                    final maxValue = [
                      15190,
                      13020,
                      2590,
                    ].reduce((a, b) => a > b ? a : b);
                    return data.value == maxValue ? '100%' : '95%';
                  },
                  cornerStyle: CornerStyle.bothFlat,
                ),
              ],
            ),
          ),
          SizedBox(
            height: 30,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              IndicatorChart(
                color: Color(0xFF3CBAB3), // Teal for مبيعات
                title: 'مبيعات',
                value: '15,190',
              ),
              IndicatorChart(
                color: Color(0xFFFFA726), // Orange for استثمار
                title: 'استثمار',
                value: '13,020',
              ),
              IndicatorChart(
                color: Color(0xFFE57373), // Red for أخرى
                title: 'أخرى',
                value: '2,590',
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'الصحة المالية',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                  Text(
                    'ملخص النمو لاخر 6 أشهر',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              Spacer(),
              Container(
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
                  icon:  Icon(Icons.keyboard_arrow_down,color: context.primary,),
                  underline: const SizedBox(), // removes default underline
                  isDense: true,
                  items: years.map((year) {
                    return DropdownMenuItem<int>(
                      value: year,
                      child: Text(
                        '$year',
                        style:  TextStyle(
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
              ),
            ],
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

  Widget _buildSummaryCard(
    BuildContext context,
    String title,
    String value,
    Color color,
  ) {
    return Container(
      // width: 120,
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: context.primary.withValues(alpha: 0.2),
          width: 1,
        ),
        // boxShadow: [
        //   BoxShadow(color: context.primary.withOpacity(0.01)),
        // ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontSize: 14)),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                value,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                width: 5,
              ),
              SvgPicture.asset(
                Assets.svg.icSar.path,
                width: 32,
                height: 34,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
