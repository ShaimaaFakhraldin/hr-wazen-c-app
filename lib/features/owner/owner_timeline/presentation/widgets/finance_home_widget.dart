import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/chart_data_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/financial_summary_entity.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/cubits/owner_timeline_cubit.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/owner_chart/finance_container_header.dart';
import 'package:hr_wazen/shared/owner_chart/home_chart_scetion.dart'
    show CircularChart;
import 'package:hr_wazen/shared/owner_chart/summary_card.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:hr_wazen/shared/widgets/GenericDropdownWidget.dart';
import 'package:hr_wazen/shared/widgets/date_selector_widget.dart';
import 'package:hr_wazen/shared/widgets/indicator_chart.dart';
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
    final state = context.watch<OwnerTimelineCubit>().state;

    final bool isSummaryLoading = state.isLoading;

    final FinancialSummaryEntityData? summaryEntityData = state.summaryData;
    final years = List<int>.generate(10, (index) => 2020 + index);
    return Column(
      children: [
        Row(
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: buildSummaryCard(
                title: context.l10n.totalSales,
                value:  '${summaryEntityData?.sales?.currentWeek ?? 0}',
                color: ThemeColors.primary, context: context,
              ),
            ),
            const SizedBox(
              width: 9,
            ),
            Expanded(
              child: buildSummaryCard(
                title: context.l10n.totalPurchases,
                value: '${summaryEntityData?.purchases?.currentWeek ?? 0}',
                color: ThemeColors.primary, context: context,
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
                context.l10n.sales,
                style: context.labelMedium?.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: selectedTabIndex == 0 ? context.adaptiveText : Colors.grey,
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
                context.l10n.purchases,
                style: context.labelMedium?.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: selectedTabIndex == 1 ? context.adaptiveText : Colors.grey,
                ),
              ),
            ),
            const Spacer(),
          //  _buildCalendarHeader(context),
          ],
        ),
        const SizedBox(height: 5),
        if (_showCalendar) _buildFullWidthCalendar(context),
        const SizedBox(height: 16),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 400),
          transitionBuilder: (child, anim) =>
              FadeTransition(opacity: anim, child: child),
          child: selectedTabIndex == 0
              ? _buildSalesSection(summaryEntityData, context)
              : _buildPurchasesSection(summaryEntityData, context),
        ),
        // AnimatedSwitcher(
        //   duration: const Duration(milliseconds: 400),
        //   transitionBuilder: (child, anim) =>
        //       FadeTransition(opacity: anim, child: child),
        //   child: selectedTabIndex == 0
        //       ? Column(
        //           key: const ValueKey('sales'),
        //           children: [
        //             SizedBox(
        //               height: 250,
        //               width: 250,
        //               child: CircularChart(
        //                 data: [
        //                   ChartData('مبيعات',  double.parse('${summaryEntityData?.sales?.currentWeek ?? 0}'), context.primary),
        //
        //                 ],
        //                 centerText:'${summaryEntityData?.sales?.currentWeek ?? 0}',
        //                 innerRadius: '65%',
        //                 textStyle:  context.labelSmall!.copyWith(
        //               color: context.adaptiveText,
        //                 fontSize: 25,
        //                 fontWeight: FontWeight.bold,
        //               ),
        //                 cornerStyle: CornerStyle.bothFlat,
        //               ),
        //             ),
        //             const SizedBox(height: 20),
        //             // Row(
        //             //   mainAxisAlignment: MainAxisAlignment.spaceAround,
        //             //   children: [
        //             //     IndicatorChart(
        //             //       color: context.primary, // Teal for مبيعات
        //             //       title: 'مبيعات',
        //             //       value: '15,190',
        //             //       img: Assets.svg.icSar.path,
        //             //     ),
        //             //     IndicatorChart(
        //             //       color: ThemeColors.chartOrange, // Orange for استثمار
        //             //       title: 'استثمار',
        //             //       value: '13,020',
        //             //       img: Assets.svg.icSar.path,
        //             //     ),
        //             //     IndicatorChart(
        //             //       color: ThemeColors.chartRed, // Red for أخرى
        //             //       title: 'أخرى',
        //             //       value: '2,590',
        //             //       img: Assets.svg.icSar.path,
        //             //     ),
        //             //   ],
        //             // ),
        //           ],
        //         )
        //       : Column(
        //           key: const ValueKey('purchases'),
        //           children: [
        //              SizedBox(
        //               height: 250,
        //               width: 250,
        //               child: CircularChart(
        //                 data: [
        //                   ChartData('purchases',double.parse('${summaryEntityData?.purchases?.currentWeek ?? 0}'), context.primary),
        //                 ],
        //                 centerText:'${summaryEntityData?.purchases?.percent ?? 0}',
        //                 innerRadius: '65%',
        //                 textStyle:  context.labelSmall!.copyWith(
        //                   color: context.adaptiveText,
        //                   fontSize: 25,
        //                   fontWeight: FontWeight.bold,
        //                 ),
        //                 cornerStyle: CornerStyle.bothFlat,
        //               ),
        //             ),
        //             // const SizedBox(height: 20),
        //             // Row(
        //             //   mainAxisAlignment: MainAxisAlignment.spaceAround,
        //             //   children: [
        //             //     IndicatorChart(
        //             //       color: context.primary,
        //             //       title: 'رواتب',
        //             //       value: '7,500',
        //             //       img: Assets.svg.icSar.path,
        //             //     ),
        //             //     IndicatorChart(
        //             //       color: ThemeColors.chartOrange,
        //             //       title: 'إيجارات',
        //             //       value: '4,500',
        //             //       img: Assets.svg.icSar.path,
        //             //     ),
        //             //     IndicatorChart(
        //             //       color: ThemeColors.chartRed,
        //             //       title: 'خدمات',
        //             //       value: '2,200',
        //             //       img: Assets.svg.icSar.path,
        //             //     ),
        //             //   ],
        //             // ),
        //           ],
        //         ),
        // ),

        const SizedBox(height: 24),
        // SectionTitleContainerHeader(
        //   title: 'الصحة المالية',
        //   subtitle: 'ملخص النمو لاخر 6 أشهر',
        //   widget:  Expanded(
        //     child: GenericDropdownWidget<int>(
        //       label: '',
        //       showLabel: false,
        //       currentValue: selectedYear,
        //       borderColor:ThemeColors.primary,
        //       textColorOnBackground: ThemeColors.primary,
        //       items: years,
        //       itemBuilder: (int value) {
        //         return Text(
        //           value.toString(),
        //           style: context.labelSmall?.copyWith(
        //             fontSize: 13,
        //             fontWeight: FontWeight.w500,
        //             height: 1.60,
        //           ),
        //         );
        //       },
        //       selectedItemBuilder: (int value) {
        //         return Text(
        //           value.toString(),
        //           style: context.labelSmall?.copyWith(
        //             fontSize: 13,
        //             fontWeight: FontWeight.w500,
        //             height: 1.60,
        //           ),
        //         );
        //       },
        //       onChanged: (value) {
        //         if (value != null) {
        //           setState(() {
        //             selectedYear = value;
        //           });
        //         }
        //       },
        //     ),
        //   ),
        //   ),
        // const SizedBox(
        //   height: 20,
        // ),

        // AspectRatio(
        //   aspectRatio: 1.2,
        //
        //   child: Container(
        //     decoration: BoxDecoration(
        //       color: context.isDarkMode ?context.colorScheme.surface : context.cardColor ,
        //       borderRadius: BorderRadius.circular(20),
        //       boxShadow: const [
        //         BoxShadow(
        //           color: Color(0x269B9B9B),
        //           blurRadius: 5,
        //           spreadRadius: 1,
        //         ),
        //       ],
        //     ),
        //     child: Padding(
        //       padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        //       child: Column(
        //         children: [
        //           Row(
        //             mainAxisAlignment: MainAxisAlignment.end,
        //             children: [
        //               Row(
        //                 children: [
        //                   Container(
        //                     width: 15,
        //                     height: 15,
        //                     decoration: BoxDecoration(
        //                       color: ThemeColors.chartPositive,
        //                       shape: BoxShape.circle,
        //
        //                     ),
        //                   ),
        //                   SizedBox(
        //                     width: 7,
        //                   ),
        //                   Text('إيجابي',style: context.labelMedium?.copyWith(color: Colors.grey),),
        //                 ],
        //               ),
        //               SizedBox(
        //                 width: 18,
        //               ),
        //               Row(
        //                 children: [
        //                   Container(
        //                     width: 15,
        //                     height: 15,
        //                     decoration: BoxDecoration(
        //                       color: ThemeColors.chartNegative,
        //                       shape: BoxShape.circle,
        //                     ),
        //                   ),
        //                   SizedBox(
        //                     width: 7,
        //                   ),
        //                   Text('سلبي',style: context.labelMedium?.copyWith(
        //                     color: Colors.grey
        //                   ),),
        //                 ],
        //               ),
        //             ],
        //           ),
        //           Expanded(
        //             child: SfCartesianChart(
        //               enableSideBySideSeriesPlacement: false,
        //               plotAreaBorderWidth: 0,
        //               primaryXAxis: DateTimeAxis(
        //                 intervalType: DateTimeIntervalType.months,
        //                 edgeLabelPlacement: EdgeLabelPlacement.none,
        //                 maximumLabels: 12,
        //                 dateFormat: DateFormat.MMM('ar'),
        //                 axisLine: const AxisLine(
        //                   width: 0,
        //                   color: Colors.transparent,
        //                 ),
        //                 majorGridLines: const MajorGridLines(
        //                   width: 0.5,
        //                   color: Colors.grey,
        //                   dashArray: [9, 9],
        //                 ),
        //                 majorTickLines: const MajorTickLines(size: 0),
        //                 labelStyle:  context.labelMedium?.copyWith(fontSize: 14),
        //                 plotBands: <PlotBand>[
        //                   // Vertical dashed line for November
        //                   PlotBand(
        //                     isVisible: true,
        //                     start: DateTime(2025, 11, 1),
        //                     end: DateTime(2025, 11, 1),
        //                     borderColor: Colors.teal,
        //                     borderWidth: 2,
        //                     dashArray: const <double>[0, 0],
        //                   ),
        //                 ],
        //               ),
        //               primaryYAxis: NumericAxis(
        //                 isVisible: true,
        //                 minimum: 0,
        //                 maximum: 70,
        //                 interval: 10,
        //                 opposedPosition: true,
        //                 labelFormat: '{value}%',
        //                 axisLine: const AxisLine(width: 0), // إزالة خط المحور
        //                 majorTickLines: const MajorTickLines(size: 0), // إزالة العلامات القصيرة بجانب الرقم
        //                 majorGridLines: const MajorGridLines(width: 0),
        //                 labelStyle: context.labelMedium?.copyWith(fontSize: 12,color: Colors.grey),
        //               ),
        //
        //
        //               // ✳️ Smoother, cleaner spline areas
        //               series: <CartesianSeries>[
        //                 SplineAreaSeries<TimeSeriesData, DateTime>(
        //                   dataSource: data1,
        //                   xValueMapper: (data, _) => data.date,
        //                   yValueMapper: (data, _) => data.value,
        //                   borderColor: ThemeColors.chartNegative,
        //                   borderWidth: 3,
        //                   splineType: SplineType.cardinal,
        //                   cardinalSplineTension: 0.5,
        //                   opacity: 0.5,
        //                   gradient: LinearGradient(
        //                     colors: [
        //                       ThemeColors.chartNegative,
        //                       const Color(0xffD9D9D9),
        //                     ],
        //                     begin: Alignment.topCenter,
        //                     end: Alignment.bottomCenter,
        //                   ),
        //                 ),
        //                 SplineAreaSeries<TimeSeriesData, DateTime>(
        //
        //                   dataSource: data2,
        //                   xValueMapper: (data, _) => data.date,
        //                   yValueMapper: (data, _) => data.value,
        //                   borderColor: ThemeColors.chartPositive,
        //                   borderWidth: 3,
        //                   splineType: SplineType.cardinal,
        //                  // cardinalSplineTension: 0.5,
        //                   opacity: 0.7,
        //                   gradient: LinearGradient(
        //                     colors: [
        //                       ThemeColors.chartPositive,
        //                       const Color(0xffD9D9D9),
        //                     ],
        //                     begin: Alignment.topCenter,
        //                     end: Alignment.bottomCenter,
        //                   ),
        //                 ),
        //
        //               ],
        //
        //               // Circle annotation at November bottom
        //               annotations: <CartesianChartAnnotation>[
        //                 CartesianChartAnnotation(
        //                   widget: const CircleAvatar(
        //                     radius: 5,
        //                     backgroundColor: Color(0xFF009688),
        //                   ),
        //                   coordinateUnit: CoordinateUnit.point,
        //                   x: DateTime(2025, 11, 1),
        //                   y: 0,
        //                 ),
        //               ],
        //             ),
        //           ),
        //         ],
        //       ),
        //     ),
        //   ),
        // ),
      ],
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
        decoration: BoxDecoration(
        color: context.adaptiveBackground,
        border: Border.all(color: context.shimmerBase),
        borderRadius: BorderRadius.circular(10),
      ),
        child: Assets.svg.icCalender.svg(colorFilter: ColorFilter.mode(Colors.grey, BlendMode.srcIn)),
        // child: Row(
        //   children: [
        //     Text(
        //       formattedMonthYear,
        //       style: context.labelMedium?.copyWith(
        //         color: context.adaptiveDropDownTextColor,
        //        // color: Color(0xff464747),
        //         fontSize: AppDimens.fS,
        //     ), ),
        //     const SizedBox(width: 4),
        //     Icon(
        //       Icons.keyboard_arrow_down,
        //       color: context.primary,
        //     ),
        //   ],
        // ),
      ),
    );
  }
  Widget _buildFullWidthCalendar(BuildContext context) {
    return MainCardWidget(
      child: DateSelectorWidget(
        showHeaderOnly: true,
        textColor: context.adaptiveText,
        lange: context.l10n.localeName,
        events: const [],
        eventDateKey: '',
        statusColors: const {},
        statusModelKey: 'status',
        selectedDate: _selectedDay ?? DateTime.now(),
        onDateSelected: (date, focusedDay) {
          setState(() {
            _selectedDay = date;
             _focusedDay = focusedDay;
          });
        },
      ),
    );
  }

  Widget _buildSalesSection(FinancialSummaryEntityData? data, BuildContext context) {
    final salesValue = double.tryParse('${data?.purchases?.currentWeek}') ?? 0;

    final double remaining = (100 - salesValue) < 0 ? 0 : (100 - salesValue);

    //
    // if (salesValue == 0) {
    //   return Center(
    //     key: const ValueKey('sales_no_data'),
    //     child: Padding(
    //       padding: const EdgeInsets.all(40.0),
    //       child: Text('لا توجد بيانات للمبيعات حالياً', style: context.labelMedium),
    //     ),
    //   );
    // }
    return SizedBox(
      height: 250,
      width: 250,
      child: CircularChart(
        data: [
          ChartData('مبيعات', salesValue, context.primary),
          ChartData('باقي', remaining, context.shimmerBase),
        ],
        centerText: '${salesValue.toInt()}%',
        innerRadius: '65%',
        textStyle: context.labelSmall!.copyWith(
          color: context.adaptiveText,
          fontSize: 25,
          fontWeight: FontWeight.bold,
        ),
        cornerStyle: CornerStyle.bothFlat,

      ),
    );
  }

  Widget _buildPurchasesSection(FinancialSummaryEntityData? data, BuildContext context) {
    final purchasesValue = double.tryParse('${data?.purchases?.currentWeek}') ?? 0;
    final double remaining = (100 - purchasesValue) < 0 ? 0 : (100 - purchasesValue);

    // if (purchasesValue == 0) {
    //   return Center(
    //     key: const ValueKey('purchases_no_data'),
    //     child: Padding(
    //       padding: const EdgeInsets.all(40.0),
    //       child: Text('لا توجد بيانات للمشتريات حالياً', style: context.labelMedium),
    //     ),
    //   );
    // }

    return Column(
      key: const ValueKey('purchases_data'),
      children: [
        SizedBox(
          height: 250,
          width: 250,
          child: CircularChart(
            data: [
              ChartData('purchases', purchasesValue, context.primary),
              ChartData('باقي', remaining, context.shimmerBase),
            ],
            centerText: '${purchasesValue.toInt()}%',
            innerRadius: '65%',
            textStyle: context.labelSmall!.copyWith(
              color: context.adaptiveText,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
            cornerStyle: CornerStyle.bothFlat,
          ),
        ),
      ],
    );
  }
}
