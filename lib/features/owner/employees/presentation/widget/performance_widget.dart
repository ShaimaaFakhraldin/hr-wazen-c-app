import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/chart_data_model.dart';
import 'package:hr_wazen/features/owner/employees/data/models/employee_info_model.dart';
import 'package:hr_wazen/features/owner/employees/data/models/employee_model.dart';
import 'package:hr_wazen/features/owner/employees/employees.dart';
import 'package:hr_wazen/features/owner/employees/presentation/cubits/employee_cubit.dart';
import 'package:hr_wazen/shared/owner_chart/finance_container_header.dart';
import 'package:hr_wazen/shared/owner_chart/home_chart_scetion.dart';
import 'package:hr_wazen/shared/widgets/GenericDropdownWidget.dart';
import 'package:hr_wazen/shared/widgets/indicator_chart.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class buildPerformanceTab extends StatefulWidget {
final  EmployeeInfoModelData? employees;
final EmployeeInfoModelDataEmployee? employee;
  const buildPerformanceTab({super.key, this.employees, this.employee});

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
  String selectedTask = 'daily';
  String selectedAttendence = 'daily';

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EmployeeCubit, EmployeeState>(
  builder: (context, state) {
    final currentAttendance = state.employeeInfoData?.attendance ?? widget.employees?.attendance;
    final currentTasks = state.employeeInfoData?.tasks ?? widget.employees?.tasks;
    return Skeletonizer(
      enabled: state.isLoadingRate,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 20),
        child: Column(
          children: [
            SectionTitleContainerHeader(
              title:context.l10n.workPeriod,
              subtitle:context.l10n.generalPerformanceSummary,
              widget: SizedBox(
                width: 120,
                child: GenericDropdownWidget<String>(
                  showLabel: false,
                  currentValue: selectedAttendence,
                  textColorOnBackground: ThemeColors.primary,
                  items: options,
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => selectedAttendence = value);
                      final id=int.parse(widget.employee!.id.toString());
                      context.read<EmployeeCubit>()
                          .getEmployeeInfo(id, _mapFilter(selectedAttendence), _mapFilter(selectedTask),
                          showLoader: false,isUpdate: true

                      );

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
                    IndicatorChart(color: const Color(0xFF3CBAB3), title: context.l10n.attenders, value: '${currentAttendance?.attendanceDays ??0}'),
                    const SizedBox(height: 20),
                    IndicatorChart(color: const Color(0xFFFFA726), title:context.l10n.vacations, value: '${currentAttendance?.vacationDays ??0}'),
                    const SizedBox(height: 20),
                    IndicatorChart(color: const Color(0xFFE57373), title: context.l10n.absent, value: '${currentAttendance?.absenceDays ??0}'),
                  ],
                ),
                SizedBox(
                  height: 175, width: 175,
                    child: Skeleton.replace(
                      // replacement is what shows while state.isLoadingRate is true
                      replacement: Bone.circle(size: 160),

                      child: _buildAttendenceChart(context,currentAttendance),
                    )

                ),
              ],
            ),
            SizedBox(height: 20,),
            SectionTitleContainerHeader(
              title:context.l10n.tasks,
              subtitle:context.l10n.generalPerformanceSummary,
              widget: SizedBox(
                width: 120,
                child: GenericDropdownWidget<String>(
                  showLabel: false,
                  currentValue: selectedTask,
                  textColorOnBackground: ThemeColors.primary,
                  items: options,
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => selectedTask = value);
                      final id=int.parse(widget.employee!.id.toString());
                      context.read<EmployeeCubit>()
                          .getEmployeeInfo(id, _mapFilter(selectedAttendence), _mapFilter(selectedTask),
                          showLoader: false,
                        isUpdate: true
                      );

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
                      IndicatorChart(color: const Color(0xFF3CBAB3), title: context.l10n.tasksCompleted, value: '${currentTasks?.completedTasks ??0 }'),
                      const SizedBox(height: 20),
                      IndicatorChart(color: const Color(0xFFFFA726), title:context.l10n.tasksInProgress, value: '${currentTasks?.inProgressTasks ??0}'),
                      const SizedBox(height: 20),
                      IndicatorChart(color: const Color(0xFFE57373), title: context.l10n.tasksDelayed, value: '${currentTasks?.notStartedTasks ??0}'),
                    ],
                  ),
                ),
                SizedBox(
                  height: 175, width: 175,
                  child: Skeleton.replace(
                    // replacement is what shows while state.isLoadingRate is true
                    replacement: Bone.circle(size: 175),

                  child: _buildTaskChart(context,currentTasks),
                       )
                ),
              ],
            ),
          ],
        ),
      ),
    );
  },
);
  }
}



Widget _buildAttendenceChart(BuildContext context,  EmployeeInfoModelDataAttendance? attendence) {
  final attendenc = (attendence?.attendancePercentage ?? 0).toDouble();
  final vacation = (attendence?.vacationPercentage ?? 0).toDouble();
  final absence = (attendence?.absencePercentage ?? 0).toDouble();
  if (attendenc == 0 && vacation == 0 && absence == 0) return  Center(child: Text(context.l10n.noDateFound));

  final maxValue = [attendenc, vacation, absence].reduce((a, b) => a > b ? a : b);
  return CircularChart(
    data: [
      ChartData('attendence', attendenc == 0 ? 0 : fixSmall(attendenc), const Color(0xFF3CBAB3)),
      ChartData('vacation', vacation == 0 ? 0 : fixSmall(vacation), const Color(0xFFFFA726)),
      ChartData('absence', absence == 0 ? 0 : fixSmall(absence), const Color(0xFFE57373)),
    ],
    centerText: "${maxValue.toStringAsFixed(0)}%",
    innerRadius: '65%',
    textStyle: context.labelSmall!.copyWith(color: context.adaptiveText, fontSize: 20, fontWeight: FontWeight.bold),
    cornerStyle: CornerStyle.bothFlat,
  );
}

Widget _buildTaskChart(BuildContext context, EmployeeInfoModelDataTasks? tasks) {
  final complete = (tasks?.completedPercentage ?? 0).toDouble();
  final pending = (tasks?.inProgressPercentage ?? 0).toDouble();
  final overdue = (tasks?.notStartedPercentage ?? 0).toDouble();
  if (complete == 0 && pending == 0 && overdue == 0) return  Center(child: Text(context.l10n.noDateFound));

  final maxValue = [complete, pending, overdue].reduce((a, b) => a > b ? a : b);
  return CircularChart(
    data: [
      ChartData('complete', complete == 0 ? 0 : fixSmall(complete), const Color(0xFF3CBAB3)),
      ChartData('pending', pending == 0 ? 0 : fixSmall(pending), const Color(0xFFFFA726)),
      ChartData('overdue', overdue == 0 ? 0 : fixSmall(overdue), const Color(0xFFE57373)),
    ],
    centerText: "${maxValue.toStringAsFixed(0)}%",
    innerRadius: '65%',
    textStyle: context.labelSmall!.copyWith(color: context.adaptiveText, fontSize: 20, fontWeight: FontWeight.bold),
    cornerStyle: CornerStyle.bothFlat,
  );
}