// expandable_calendar_widget.dart

import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:hr_wazen/config/constants/app_borders.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';

class ExpandableCalendarWidget extends StatefulWidget {
  final Function(DateTime selectedDate) onDateSelected;

  const ExpandableCalendarWidget({super.key, required this.onDateSelected});

  @override
  State<ExpandableCalendarWidget> createState() => _ExpandableCalendarWidgetState();
}

class _ExpandableCalendarWidgetState extends State<ExpandableCalendarWidget> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  CalendarFormat _calendarFormat = CalendarFormat.month;
  bool _showCalendar = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header
        InkWell(
          onTap: () => setState(() => _showCalendar = !_showCalendar),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white),
              borderRadius: AppBorders.borderRadiusSm,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(_showCalendar ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down),
                const SizedBox(width: 4),
                Text(
                  DateFormat('MMMM yyyy', 'ar').format(_focusedDay),
                  style: const TextStyle(fontSize: AppDimens.x3s),
                ),
              ],
            ),
          ),
        ),

        // Calendar
        // if (_showCalendar)
        //   Container(
        //     height: context.screenHeight * AppDimens.alpha5,
        //     width: context.screenWidth,
        //     decoration: BoxDecoration(
        //       color: AppColors.primary
        //     ),
        //     child: TableCalendar(
        //       locale: 'ar',
        //       firstDay: DateTime(2020),
        //       lastDay: DateTime(2030),
        //       focusedDay: _focusedDay,
        //       calendarFormat: _calendarFormat,
        //       selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
        //       onDaySelected: (selectedDay, focusedDay) {
        //         setState(() {
        //           _selectedDay = selectedDay;
        //           _focusedDay = focusedDay;
        //         });
        //         widget.onDateSelected(selectedDay);
        //       },
        //       onFormatChanged: (format) {
        //         setState(() {
        //           _calendarFormat = format;
        //         });
        //       },
        //       onPageChanged: (focusedDay) {
        //         _focusedDay = focusedDay;
        //       },
        //       headerStyle: HeaderStyle(formatButtonVisible: false, titleCentered: true),
        //       calendarStyle: CalendarStyle(
        //         selectedDecoration: BoxDecoration(
        //           color: Colors.black.withOpacity(0.2),
        //           borderRadius: AppBorders.borderRadiusSm10,
        //         ),
        //         todayDecoration: BoxDecoration(
        //           color: Colors.grey.withOpacity(0.3),
        //           borderRadius: AppBorders.borderRadiusSm10,
        //         ),
        //       ),
        //       daysOfWeekHeight: 32,
        //     ),
        //   ),
      ],
    );
  }
}
