import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/domain/enums/task_status_enum.dart';
import 'package:hr_wazen/shared/widgets/date_selector_widget.dart';
import 'package:intl/intl.dart';

class CustomActionAppBarWidget extends StatefulWidget {
  const CustomActionAppBarWidget({
    required this.statistics,
    required this.onDateSelected,
    this.showCalendarByDefault = true,
    this.initialDate,
    super.key,
    this.backgroundColor,
  });

  final List<Map<String, String>> statistics;
  final void Function(DateTime selectedDay, DateTime focusedDay) onDateSelected;
  final Color? backgroundColor;
  final bool? showCalendarByDefault;
  final DateTime? initialDate;

  @override
  State<CustomActionAppBarWidget> createState() =>
      _CustomActionAppBarWidgetState();
}

class _CustomActionAppBarWidgetState extends State<CustomActionAppBarWidget> {
  late DateTime _focusedDay;
  DateTime? _selectedDay;
  bool _showCalendar = false;

  @override
  void initState() {
    super.initState();
    _focusedDay = widget.initialDate ?? DateTime.now();
    _selectedDay = widget.initialDate;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        right: 5,
        left: 5,
        bottom: _showCalendar ? 0 : 10,
      ),
      color: widget.backgroundColor ?? context.primary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
             if( widget.showCalendarByDefault ?? false) _buildCalendarHeader(),
              const SizedBox(
                width: 5,
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [..._buildDynamicStatistics()],
                ),
              ),
            ],
          ),
          if (_showCalendar) _buildFullWidthCalendar(),
        ],
      ),
    );
  }

  List<Widget> _buildDynamicStatistics() {
    final widgets = <Widget>[];

    for (var i = 0; i < widget.statistics.length; i++) {
      if (i != 0) {
        widgets.add(_buildSeparator());
      }
      widgets.add(_buildStatistics(widget.statistics[i]));
    }

    return widgets;
  }

  Widget _buildStatistics(Map<String, String> item) {
    final screenScale = MediaQuery.of(context).size.width / 375.0;
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                item['number'] ?? '',
                style: TextStyle(
                  fontSize: AppDimens.x3s * screenScale,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 2),
              Transform.translate(
                offset: const Offset(0, -4),
                child: Text(
                  item['unit'] ?? '',
                  style: TextStyle(
                    fontSize: AppDimens.x4s * screenScale,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),

          Text(
            item['label'] ?? '',
            style: const TextStyle(
              fontSize: AppDimens.fXS,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSeparator() {
    return Container(
      width: 1,
      height: 40,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [
            Colors.white.withValues(alpha: 0.1),
            Colors.white.withValues(alpha: 0.4),
            Colors.white.withValues(alpha: 0.1),
          ],
        ),
      ),
    );
  }

  Widget _buildCalendarHeader() {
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
            const Icon(Icons.keyboard_arrow_down, color: Colors.white),
            const SizedBox(width: 4),
            Text(
              formattedMonthYear,
              style: const TextStyle(
                color: Colors.white,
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
      padding: const EdgeInsets.all(15),
      child: DateSelectorWidget(
        showHeaderOnly: true,
        backgroundColor: context.primary,
        textColor: Colors.white,
        lange: context.l10n.localeName,
        events: const [],
        eventDateKey: '',
        statusColors: TaskStatusEnum.getTaskStatusColorMap(),
        statusModelKey: 'status',
        selectedDate: _selectedDay ?? DateTime.now(),
        onDateSelected: (date, focusedDay) {
          setState(() {
            _selectedDay = date;
            _focusedDay = focusedDay;
          });
          widget.onDateSelected(date, focusedDay);
        },
      ),
    );
  }
}
