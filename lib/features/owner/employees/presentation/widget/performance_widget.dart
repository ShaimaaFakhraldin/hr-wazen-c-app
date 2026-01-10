import 'package:flutter/cupertino.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/chart_data_model.dart';
import 'package:hr_wazen/shared/owner_chart/finance_container_header.dart';
import 'package:hr_wazen/shared/owner_chart/home_chart_scetion.dart';
import 'package:hr_wazen/shared/widgets/GenericDropdownWidget.dart';
import 'package:hr_wazen/shared/widgets/indicator_chart.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class buildPerformanceTab extends StatefulWidget {
  const buildPerformanceTab({super.key});

  @override
  State<buildPerformanceTab> createState() => _buildPerformanceTabState();
}

class _buildPerformanceTabState extends State<buildPerformanceTab> {
  final List<String> options = [
    'daily',
    'monthly',
    'quarterly',
    'half_yearly',
    'yearly',
  ];

// 2. Initialize with the static key
  String selectedValue = 'daily';

// 3. This maps the static key to the specific word the API wants
  String _mapFilter(String key) {
    switch (key) {
      case 'daily': return 'day';
      case 'monthly': return 'month';
      case 'quarterly': return 'quarter_year';
      case 'half_yearly': return 'half_year';
      case 'yearly': return 'year';
      default: return 'day';
    }
  }

// 4. This maps the static key to the translation for the UI
  String _getLabel(BuildContext context, String key) {
    switch (key) {
      case 'daily': return context.l10n.daily;
      case 'monthly': return context.l10n.monthly;
      case 'quarterly': return context.l10n.quarterly;
      case 'half_yearly': return context.l10n.halfYearly;
      case 'yearly': return context.l10n.yearly;
      default: return key;
    }
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 20),
      child: Column(
        children: [
          SectionTitleContainerHeader(
            title:context.l10n.workPeriod,
            subtitle:context.l10n.generalPerformanceSummary,
            widget: SizedBox(
              width: 100,
              child: GenericDropdownWidget<String>(
                showLabel: false,
                currentValue: selectedValue,
                textColorOnBackground: ThemeColors.primary,
                items: options,
                onChanged: (value) {
                  if (value != null) {
                    setState(() => selectedValue = value);
                    //
                    // context
                    //     .read<EmployeeCubit>()
                    //     .getEmployeeAttendenceRate(
                    //   _mapFilter(value),
                    // );

                  }
                },
                itemBuilder: (key) => Text(_getLabel(context, key)),
                selectedItemBuilder: (key) => Text(_getLabel(context, key)),
                label: '',
              ),
            ),
          ),
          const SizedBox(height: 30,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IndicatorChart(color: const Color(0xFF3CBAB3), title: context.l10n.attenders, value: '${50}'),
                  const SizedBox(height: 20),
                  IndicatorChart(color: const Color(0xFFFFA726), title:context.l10n.vacations, value: '${20}'),
                  const SizedBox(height: 20),
                  IndicatorChart(color: const Color(0xFFE57373), title: context.l10n.absent, value: '${10}'),
                ],
              ),
              SizedBox(
                height: 175, width: 175,
                child: _buildChart(context),
              ),
            ],
          ),
          SizedBox(height: 20,),
          SectionTitleContainerHeader(
            title:context.l10n.tasks,
            subtitle:context.l10n.generalPerformanceSummary,
            widget: SizedBox(
              width: 100,
              child: GenericDropdownWidget<String>(
                showLabel: false,
                currentValue: selectedValue,
                textColorOnBackground: ThemeColors.primary,
                items: options,
                onChanged: (value) {
                  if (value != null) {
                    setState(() => selectedValue = value);
                    //
                    // context
                    //     .read<EmployeeCubit>()
                    //     .getEmployeeAttendenceRate(
                    //   _mapFilter(value),
                    // );

                  }
                },
                itemBuilder: (key) => Text(_getLabel(context, key)),
                selectedItemBuilder: (key) => Text(_getLabel(context, key)),
                label: '',
              ),
            ),
          ),
          SizedBox(height: 30,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IndicatorChart(color: const Color(0xFF3CBAB3), title: context.l10n.tasksCompleted, value: '${50}'),
                    const SizedBox(height: 20),
                    IndicatorChart(color: const Color(0xFFFFA726), title:context.l10n.tasksInProgress, value: '${20}'),
                    const SizedBox(height: 20),
                    IndicatorChart(color: const Color(0xFFE57373), title: context.l10n.tasksDelayed, value: '${10}'),
                  ],
                ),
              ),
              SizedBox(
                height: 175, width: 175,
                child: _buildChart(context),
              ),
            ],
          ),
        ],
      ),
    );
  }
}



Widget _buildChart(BuildContext context){
  // final accepted = (stats?.data?.acceptedPercent ?? 0).toDouble();
  // final pending = (stats?.data?.pendingPercent ?? 0).toDouble();
  // final rejected = (stats?.data?.rejectedPercent ?? 0).toDouble();
  // if (accepted == 0 && pending == 0 && rejected == 0) return const Center(child: Text("لا توجد بيانات"));
  //
  // final maxValue = [accepted, pending, rejected].reduce((a, b) => a > b ? a : b);
  return CircularChart(
    data: [
      ChartData('مقبولة', 50, const Color(0xFF3CBAB3)),
      ChartData('معلقة', 10, const Color(0xFFFFA726)),
      ChartData('مرفوضة', 30, const Color(0xFFE57373)),
    ],
    centerText: "${50}%",
    innerRadius: '65%',
    textStyle: context.labelSmall!.copyWith(color: context.adaptiveText, fontSize: 20, fontWeight: FontWeight.bold),
    cornerStyle: CornerStyle.bothFlat,
  );
}