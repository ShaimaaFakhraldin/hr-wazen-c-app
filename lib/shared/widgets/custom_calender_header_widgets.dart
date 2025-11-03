import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/domain/enums/task_status_enum.dart';
import 'package:hr_wazen/shared/widgets/date_selector_widget.dart';
import 'package:intl/intl.dart';

class ExpandableCalendarHeaderWidget extends StatefulWidget {
  const ExpandableCalendarHeaderWidget({
    required this.title,
    super.key,
    this.backgroundColor,
  });
  final String title;
  final Color? backgroundColor;

  @override
  State<ExpandableCalendarHeaderWidget> createState() =>
      _ExpandableCalendarHeaderWidgetState();
}

class _ExpandableCalendarHeaderWidgetState
    extends State<ExpandableCalendarHeaderWidget> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  bool _showCalendar = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              context.l10n.files,
              style: const TextStyle(
                fontSize: AppDimens.f2XL,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
            const Spacer(),
            _buildCalendarHeader(),
          ],
        ),
        if (_showCalendar)
          Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: context.primary,
              border: Border.all(
                color: context.primary.withValues(alpha: 0.2),
              ),
              borderRadius: AppBorders.borderRadiusSm,
            ),
            child: _buildFullWidthCalendar(),
          ),
      ],
    );
  }

  Widget _buildCalendarHeader() {
    final formattedMonthYear = DateFormat(
      'MMMM yyyy',
      'ar',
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
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.2),
          ),
          borderRadius: AppBorders.borderRadiusSm,
        ),
        child: Row(
          children: [
            const Icon(Icons.keyboard_arrow_down, color: Colors.black),
            const SizedBox(width: 4),
            Text(
              formattedMonthYear,
              style: const TextStyle(
                color: Colors.black,
                fontSize: AppDimens.x3s,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFullWidthCalendar() {
    return DateSelectorWidget(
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
      },
    );
  }
}
