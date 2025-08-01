// expandable_calendar_widget.dart

import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

// class ExpandableCalendarWidget extends StatefulWidget {
//   final Function(DateTime selectedDate) onDateSelected;
//
//   const ExpandableCalendarWidget({super.key, required this.onDateSelected});
//
//   @override
//   State<ExpandableCalendarWidget> createState() => _ExpandableCalendarWidgetState();
// }
//
// class _ExpandableCalendarWidgetState extends State<ExpandableCalendarWidget> {
//   DateTime _focusedDay = DateTime.now();
//   DateTime? _selectedDay;
//   CalendarFormat _calendarFormat = CalendarFormat.month;
//   bool _showCalendar = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // Header
//         InkWell(
//           onTap: () => setState(() => _showCalendar = !_showCalendar),
//           child: Container(
//             padding: const EdgeInsets.all(8),
//             decoration: BoxDecoration(
//               border: Border.all(color: Colors.white),
//               borderRadius: AppBorders.borderRadiusSm,
//             ),
//             child: Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Icon(_showCalendar ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down),
//                 const SizedBox(width: 4),
//                 Text(
//                   DateFormat('MMMM yyyy', 'ar').format(_focusedDay),
//                   style: const TextStyle(fontSize: AppDimens.x3s),
//                 ),
//               ],
//             ),
//           ),
//         ),
//
//        // Calendar
//         if (_showCalendar)
//           Container(
//             height: context.screenHeight * .2,
//             width: context.screenWidth* .2,
//             decoration: BoxDecoration(
//               color: AppColors.primary
//             ),
//             child: TableCalendar(
//               locale: 'ar',
//               firstDay: DateTime(2020),
//               lastDay: DateTime(2030),
//               focusedDay: _focusedDay,
//               calendarFormat: _calendarFormat,
//               selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
//               onDaySelected: (selectedDay, focusedDay) {
//                 setState(() {
//                   _selectedDay = selectedDay;
//                   _focusedDay = focusedDay;
//                 });
//                 widget.onDateSelected(selectedDay);
//               },
//               onFormatChanged: (format) {
//                 setState(() {
//                   _calendarFormat = format;
//                 });
//               },
//               onPageChanged: (focusedDay) {
//                 _focusedDay = focusedDay;
//               },
//               headerStyle: HeaderStyle(formatButtonVisible: false, titleCentered: true),
//               calendarStyle: CalendarStyle(
//                 selectedDecoration: BoxDecoration(
//                   color: Colors.black.withOpacity(0.2),
//                   borderRadius: AppBorders.borderRadiusSm10,
//                 ),
//                 todayDecoration: BoxDecoration(
//                   color: Colors.grey.withOpacity(0.3),
//                   borderRadius: AppBorders.borderRadiusSm10,
//                 ),
//               ),
//               daysOfWeekHeight: 32,
//             ),
//           ),
//       ],
//     );
//   }
// }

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

class _ExpandableCalendarHeaderWidgetState extends State<ExpandableCalendarHeaderWidget> {
  DateTime _focusedDay = DateTime.now();
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime? _selectedDay;
  bool _showCalendar = false;

  @override
  void initState() {
    super.initState();
    initializeDateFormatting('ar', null);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(context.l10n.files,
              style:  const TextStyle(
                fontSize: AppDimens.fontSize18,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
                //decoration: TextDecoration.underline,
              ),
              // textAlign: TextAlign.center, // Centers the text
            ),
            Spacer(),
            _buildCalendarHeader(),

          ],
        ),
        if (_showCalendar) _buildFullWidthCalendar(),
      ],
    );
  }


  Widget _buildStatistics(Map<String, String> item) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              item['number'] ?? '',
              style: const TextStyle(
                fontSize: AppDimens.x3s,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 4),
            Text(
              item['unit'] ?? '',
              textAlign: TextAlign.left,
              style: const TextStyle(
                fontSize: AppDimens.x4s,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ],
        ),
        Text(
          item['label'] ?? '',
          style: const TextStyle(fontSize: AppDimens.x4s, color: Colors.white),
        ),
      ],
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
          border: Border.all(color: Colors.white.withValues(alpha: 0.2), width: 1),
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
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primary
      ),
      child: TableCalendar<void>(
        locale: 'ar',
        firstDay: DateTime.utc(2020, 1, 1),
        lastDay: DateTime.utc(2030, 12, 31),
        focusedDay: _focusedDay,
        calendarFormat: _calendarFormat,
        selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
        onDaySelected: (selectedDay, focusedDay) {
          setState(() {
            _selectedDay = selectedDay;
            _focusedDay = focusedDay;
          });
        },
        onFormatChanged: (format) {
          setState(() {
            _calendarFormat = format;
          });
        },
        onPageChanged: (focusedDay) {
          _focusedDay = focusedDay;
        },
        headerStyle: HeaderStyle(
          formatButtonVisible: false,
          titleCentered: true,
          leftChevronIcon: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.primary.withValues(alpha:0.2), width: 1),
              borderRadius: AppBorders.borderRadiusSm,
            ),
            child: const Center(
              child: Icon(Icons.chevron_left, color: Colors.white),
            ),
          ),
          rightChevronIcon: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white.withValues(alpha:0.2), width: 1),
              borderRadius: AppBorders.borderRadiusSm,
            ),
            child: const Center(
              child: Icon(Icons.chevron_right, color: Colors.white),
            ),
          ),
          titleTextFormatter: (date, locale) =>
              DateFormat('MMMM yyyy', 'ar').format(date),
          titleTextStyle: const TextStyle(
            color: Colors.white,
            fontSize: AppDimens.x8s,
          ),
        ),
        calendarStyle: CalendarStyle(
          defaultTextStyle: const TextStyle(color: Colors.white),
          weekendTextStyle: const TextStyle(color: Colors.white),
          outsideTextStyle: TextStyle(color: Colors.white.withValues(alpha:0.4)),
        ),
        calendarBuilders: CalendarBuilders(
          selectedBuilder: (context, date, _) {
            return Container(
              margin: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha:0.3),
                borderRadius: AppBorders.borderRadiusSm10,
              ),
              alignment: Alignment.center,
              child: Text(
                '${date.day}',
                style: const TextStyle(color: Colors.white),
              ),
            );
          },
          todayBuilder: (context, date, _) {
            return Container(
              margin: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.4),
                borderRadius: AppBorders.borderRadiusSm10,
              ),
              alignment: Alignment.center,
              child: Text(
                '${date.day}',
                style: const TextStyle(color: Colors.white),
              ),
            );
          },
        ),
        daysOfWeekStyle: const DaysOfWeekStyle(
          weekdayStyle: TextStyle(color: Colors.white),
          weekendStyle: TextStyle(color: Colors.white),
        ),
        daysOfWeekHeight: 32,
      ),
    );
  }
}
