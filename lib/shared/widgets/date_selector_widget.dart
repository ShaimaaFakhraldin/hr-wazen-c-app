import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/core/utilities/helper.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

/// A compact financial chart row displaying performance percentage,
/// trend chart, and a labeled value.
///
/// Updates:
/// - `backgroundColor` made optional (no gradient if null).
/// - Added support for dynamic chart color and trend direction.
///
/// Features:
/// - Displays percentage with up/down arrow indicator.
/// - Smooth curved line chart with optional gradient fill.
/// - Dotted baseline under the chart (using `CustomPainter`).
/// - RTL-friendly layout for Arabic text.
/// - Customizable colors and data values.

class DateSelectorWidget extends StatefulWidget {
  const DateSelectorWidget({
    required this.selectedDate,
    required this.onDateSelected,
    required this.lange,
    required this.events,
    required this.eventDateKey,
    this.backgroundColor,
    this.textColor,
    this.statusColors,
    this.statusModelKey,
    this.showHeader = true,
    this.isSingleMonth = false,
    this.showHeaderOnly = false,
    this.eventsColorList,
    super.key,
  }) : assert(
  (eventsColorList == null &&
      statusColors != null &&
      statusModelKey != null) ||
      (eventsColorList != null &&
          statusColors == null &&
          statusModelKey == null),
  'Either eventsColorList must be provided, or statusColors and '
      'statusModelKey must be provided, but not both.',
  );

  final DateTime selectedDate;
  final bool showHeader;
  final bool showHeaderOnly;
  final String lange;
  final Color? backgroundColor;
  final Color? textColor;
  final bool isSingleMonth;
  final List<Map<String, dynamic>> events;
  final List<Color>? eventsColorList;
  final Map<String, String>? statusColors;
  final String eventDateKey;
  final String? statusModelKey;
  final void Function(DateTime selectedDay, DateTime focusedDay) onDateSelected;

  @override
  State<DateSelectorWidget> createState() => _DateSelectorWidgetState();
}

class _DateSelectorWidgetState extends State<DateSelectorWidget> {
  late DateTime _focusedDay;
  late DateTime _selectedDay;
  late Map<DateTime, Set<Map<String, dynamic>>> _eventsMap;

  Color get txtColor => widget.textColor ?? Colors.black;

  @override
  void initState() {
    super.initState();
    _selectedDay = widget.selectedDate;
    _focusedDay = widget.selectedDate;
    _eventsMap = _getEventsMap(widget.events);
  }

  @override
  void didUpdateWidget(covariant DateSelectorWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!isSameDay(oldWidget.selectedDate, widget.selectedDate) ||
        oldWidget.events != widget.events) {
      setState(() {
        _selectedDay = widget.selectedDate;
        _focusedDay = widget.selectedDate;
        _eventsMap = _getEventsMap(widget.events);
      });
    }
  }

  Map<DateTime, Set<Map<String, dynamic>>> _getEventsMap(
      List<Map<String, dynamic>> events,) {
    final map = <DateTime, Set<Map<String, dynamic>>>{};

    for (final item in events) {
      final rawDate = item[widget.eventDateKey];
      if (rawDate == null || rawDate is! String || rawDate.trim().isEmpty) {
        continue;
      }
      try {
        final eventDate = DateTime.parse(rawDate.trim());
        final date = DateTime(eventDate.year, eventDate.month, eventDate.day);
        map.putIfAbsent(date, () => <Map<String, dynamic>>{}).add(item);
      } catch (_) {
        continue;
      }
    }

    return map;
  }

  List<Map<String, dynamic>> _getEventsForDay(DateTime day) {
    return _eventsMap[DateTime(day.year, day.month, day.day)]?.toList() ?? [];
  }

  List<Color> _extractStatusColors(List<Map<String, dynamic>> events) {
    if (widget.eventsColorList != null) {
      return widget.eventsColorList!;
    } else {
      final statusColors = <Color>{};
      for (final task in events) {
        final status = task[widget.statusModelKey]?.toString();
        widget.statusColors?.forEach((key, color) {
          if (key.contains(status ?? '')) {
            statusColors.add(colorFromHex(color));
          }
        });
      }
      return statusColors.toList();
    }
  }

  Widget _buildEventsMarker(List<Map<String, dynamic>> events, {
    bool isSelected = false,
    bool isOutside = false,
  }) {
    final colors = widget.eventsColorList != null
        ? widget.eventsColorList!.take(3).toList()
        : _extractStatusColors(events).take(3).toList();
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: colors
          .map(
            (color) => Container(
              width: 5,
              height: 5,
              margin: const EdgeInsets.symmetric(horizontal: 1),
              decoration: BoxDecoration(
                color: isSelected
                    ? color
                    : (isOutside ? color.withOpacity(0.5) : color),
                shape: BoxShape.circle,
              ),
            ),
      )
          .toList(),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildNavButton(Icons.chevron_left, () {
          setState(() {
            _focusedDay = DateTime(
              _focusedDay.year,
              _focusedDay.month - 1,
              _focusedDay.day,
            );
          });
          widget.onDateSelected(_focusedDay, _focusedDay);
        }),
        Column(
          children: [
            Text(
              getMonthName(_focusedDay, widget.lange),
              style: TextStyle(
                color: txtColor,
                fontSize: 20,
                fontWeight: FontWeight.w500,
                height: 0.80,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${_focusedDay.year}',
              style: TextStyle(
                color: txtColor.withOpacity(0.7),
                fontSize: 12,
                fontWeight: FontWeight.w500,
                height: 1.33,
              ),
            ),
          ],
        ),
        _buildNavButton(Icons.chevron_right, () {
          setState(() {
            _focusedDay = DateTime(
              _focusedDay.year,
              _focusedDay.month + 1,
              _focusedDay.day,
            );
          });
          widget.onDateSelected(_focusedDay, _focusedDay);
        }),
      ],
    );
  }

  Widget _buildNavButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 34,
        height: 34,
        decoration: ShapeDecoration(
          shape: RoundedRectangleBorder(
            side: BorderSide(color: txtColor.withValues(alpha: 0.3)),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Icon(icon, color: txtColor, size: 28),
      ),
    );
  }

  String getMonthName(DateTime date, String locale) {
    return DateFormat.MMMM(locale).format(date);
  }

  @override
  Widget build(BuildContext context) {
    final hasBackground = widget.backgroundColor != null;

    return Container(
      decoration: hasBackground
          ? BoxDecoration(
        gradient: LinearGradient(
          colors: [
            widget.backgroundColor!,
            widget.backgroundColor!.withOpacity(0.9),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      )
          : null,
      child: Column(
        children: [
          if (widget.isSingleMonth)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () => context.router.back(),
                    child: SizedBox(
                      width: 34,
                      height: 34,
                      child: Icon(
                        Icons.arrow_back,
                        color: txtColor,
                        size: 28,
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      Text(
                        getMonthName(_focusedDay, widget.lange),
                        style: TextStyle(
                          color: txtColor,
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${_focusedDay.year}',
                        style: TextStyle(
                          color: txtColor.withOpacity(0.7),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 34, height: 34),
                ],
              ),
            ),
          if (widget.showHeader && !widget.isSingleMonth)
            _buildHeader()
          else
            const SizedBox(height: 20),
          if (!widget.showHeaderOnly)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TableCalendar(
                firstDay: DateTime.utc(2020),
                lastDay: DateTime.utc(2030, 12, 31),
                focusedDay: _focusedDay,
                eventLoader: _getEventsForDay,
                selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                onDaySelected: (selectedDay, focusedDay) {
                  setState(() {
                    _selectedDay = selectedDay;
                    _focusedDay = focusedDay;
                  });
                  widget.onDateSelected(selectedDay, focusedDay);
                },
                onPageChanged: (focusedDay) =>
                    setState(() {
                      _focusedDay = focusedDay;
                    }),
                headerVisible: false,
                calendarStyle: CalendarStyle(
                  defaultTextStyle: TextStyle(
                    color: txtColor,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                  weekendTextStyle: TextStyle(
                    color: txtColor,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                  outsideTextStyle: TextStyle(
                    color: txtColor.withOpacity(0.4),
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                  todayDecoration: BoxDecoration(
                    color: txtColor.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  selectedDecoration: BoxDecoration(
                    color: txtColor.withOpacity(0.25),
                    shape: BoxShape.circle,
                  ),
                  selectedTextStyle: TextStyle(
                    color: txtColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  todayTextStyle: TextStyle(
                    color: txtColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                daysOfWeekStyle: DaysOfWeekStyle(
                  weekdayStyle: TextStyle(
                    color: txtColor.withOpacity(0.7),
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                  weekendStyle: TextStyle(
                    color: txtColor.withOpacity(0.7),
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                calendarBuilders: CalendarBuilders(
                  markerBuilder: (context, date, events) {
                    if (events.isNotEmpty) {
                      return Positioned(
                        bottom: 4,
                        child:
                        _buildEventsMarker(events.cast<Map<String, dynamic>>()),
                      );
                    }
                    return null;
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}
