import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_borders.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class CustomActionAppBarWidget extends StatefulWidget {
  const CustomActionAppBarWidget({
    required this.statistics,
    super.key,
    this.backgroundColor,
  });
  final List<Map<String, String>> statistics;
  final Color? backgroundColor;

  @override
  State<CustomActionAppBarWidget> createState() =>
      _CustomActionAppBarWidgetState();
}

class _CustomActionAppBarWidgetState extends State<CustomActionAppBarWidget> {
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
    return ColoredBox(
      color: widget.backgroundColor ?? AppColors.primary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [_buildCalendarHeader(), ..._buildDynamicStatistics()],
          ),
          if (_showCalendar) _buildFullWidthCalendar(),
        ],
      ),
    );
  }

  List<Widget> _buildDynamicStatistics() {
    List<Widget> widgets = [];

    for (int i = 0; i < widget.statistics.length; i++) {
      widgets.add(_buildSeparator());
      widgets.add(_buildStatistics(widget.statistics[i]));
    }

    return widgets;
  }

  Widget _buildStatistics(Map<String, String> item) {
    final screenScale = MediaQuery.of(context).size.width / 375.0;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          //textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              item['number'] ?? '',
              style: TextStyle(
                fontSize: AppDimens.x3s*screenScale,
                color: Colors.white,
                fontWeight: FontWeight.bold,
                textBaseline: TextBaseline.alphabetic,
              ),
            ),
            const SizedBox(width: 4),
            Text(
              item['unit'] ?? '',
              style:  TextStyle(
                fontSize: AppDimens.x4s* screenScale,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                textBaseline: TextBaseline.alphabetic,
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
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.2),
            width: 1,
          ),
          borderRadius: AppBorders.borderRadiusSm,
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
    return TableCalendar<void>(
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
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.2),
              width: 1,
            ),
            borderRadius: AppBorders.borderRadiusSm,
          ),
          child: const Center(
            child: Icon(Icons.chevron_left, color: Colors.white),
          ),
        ),
        rightChevronIcon: Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.2),
              width: 1,
            ),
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
        outsideTextStyle: TextStyle(color: Colors.white.withValues(alpha: 0.4)),
      ),
      calendarBuilders: CalendarBuilders(
        selectedBuilder: (context, date, _) {
          return Container(
            margin: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.3),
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
    );
  }
}
