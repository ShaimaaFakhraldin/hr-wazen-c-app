import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/core/utilities/helper.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

/// A customizable calendar widget for selecting dates and displaying
/// event markers.
///
/// Features:
/// - Highlights selected and today dates.
/// - Shows colored markers for events based on their status.
/// - Supports single month and multi-month navigation.
/// - Customizable header, colors, and event mapping.
///
/// Parameters:
/// - [selectedDate]: The initially selected date.
/// - [onDateSelected]: Callback when a date is selected.
/// - [mainColor]: Main color for the calendar background.
/// - [lange]: Locale for month names.
/// - [events]: List of event maps.
/// - [statusColors]: Map of status keys to color hex strings.
/// - [eventDateKey]: Key for event date in event map.
/// - [statusModelKey]: Key for status in event map.
/// - [showHeader]: Whether to show the header.
/// - [isSingleMonth]: Whether to show only a single month.
class DateSelectorWidget extends StatefulWidget {
  const DateSelectorWidget({
    required this.selectedDate,
    required this.onDateSelected,
    required this.mainColor,
    required this.lange,
    required this.events,
    required this.eventDateKey,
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
  final Color mainColor;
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
    List<Map<String, dynamic>> events,
  ) {
    final map = <DateTime, Set<Map<String, dynamic>>>{};

    for (final item in events) {
      final rawDate = item[widget.eventDateKey];

      // Skip if null or not a valid string
      if (rawDate == null || rawDate is! String || rawDate.trim().isEmpty) {
        continue;
      }

      try {
        final eventDate = DateTime.parse(rawDate.trim());
        final date = DateTime(eventDate.year, eventDate.month, eventDate.day);
        map.putIfAbsent(date, () => <Map<String, dynamic>>{}).add(item);
      } catch (e) {
        // Skip invalid or malformed dates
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

  Widget _buildEventsMarker(
    List<Map<String, dynamic>> events, {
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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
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
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  height: 0.80,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${_focusedDay.year}',
                style: const TextStyle(
                  color: Color(0xFFE3E3E3),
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
      ),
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
            side: const BorderSide(color: Color(0x59E4E4FA)),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Icon(icon, color: Colors.white, size: 28),
      ),
    );
  }

  String getMonthName(DateTime date, String locale) {
    return DateFormat.MMMM(locale).format(date);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            widget.mainColor,
            widget.mainColor.withValues(alpha: 0.9),
          ],
        ),
      ),
      child: Column(
        children: [
          if (widget.isSingleMonth)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 10,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () => context.router.back(),
                    child: const SizedBox(
                      width: 34,
                      height: 34,
                      child: Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      Text(
                        getMonthName(_focusedDay, widget.lange),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          height: 0.80,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${_focusedDay.year}',
                        style: const TextStyle(
                          color: Color(0xFFE3E3E3),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          height: 1.33,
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
          Visibility(
            visible: !widget.showHeaderOnly,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TableCalendar(
                firstDay: DateTime.utc(2020),
                lastDay: DateTime.utc(2030, 12, 31),
                focusedDay: _focusedDay,
                selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                onDaySelected: (selectedDay, focusedDay) {
                  setState(() {
                    _selectedDay = selectedDay;
                    _focusedDay = focusedDay;
                  });
                  widget.onDateSelected(selectedDay, focusedDay);
                },
                onPageChanged: (focusedDay) {
                  setState(() {
                    _focusedDay = focusedDay;
                  });
                },
                headerVisible: false,
                calendarStyle: CalendarStyle(
                  weekendTextStyle: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                  defaultTextStyle: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                  outsideTextStyle: TextStyle(
                    color: Colors.white.withValues(alpha: 0.5),
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                  todayDecoration: ShapeDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment(0.70, 0.72),
                      end: Alignment(-0.10, -0.57),
                      colors: [Color(0xFF2DD4BF), Color(0x002DD4BF)],
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                  selectedDecoration: ShapeDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment(0.70, 0.72),
                      end: Alignment(-0.10, -0.57),
                      colors: [Color(0xFF2DD4BF), Color(0x002DD4BF)],
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                  selectedTextStyle: TextStyle(
                    color: widget.mainColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  todayTextStyle: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                daysOfWeekStyle: const DaysOfWeekStyle(
                  weekdayStyle: TextStyle(
                    color: Color(0xFFE3E3E3),
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    height: 1.23,
                  ),
                  weekendStyle: TextStyle(
                    color: Color(0xFFE3E3E3),
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    height: 1.23,
                  ),
                ),
                calendarBuilders: CalendarBuilders(
                  markerBuilder: (context, date, events) {
                    if (events.isNotEmpty) {
                      return Positioned(
                        bottom: 4,
                        child: _buildEventsMarker(
                          events.cast<Map<String, dynamic>>(),
                        ),
                      );
                    }
                    return null;
                  },
                  defaultBuilder: (context, date, _) {
                    final events = _getEventsForDay(date);
                    return Container(
                      margin: const EdgeInsets.all(6),
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${date.day}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          if (events.isNotEmpty) const SizedBox(height: 2),
                          if (events.isNotEmpty) _buildEventsMarker(events),
                        ],
                      ),
                    );
                  },
                  selectedBuilder: (context, date, _) {
                    final events = _getEventsForDay(date);
                    return Container(
                      margin: const EdgeInsets.all(6),
                      alignment: Alignment.center,
                      decoration: ShapeDecoration(
                        color: const Color(0xFF1FA493),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${date.day}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (events.isNotEmpty) const SizedBox(height: 2),
                          if (events.isNotEmpty)
                            _buildEventsMarker(events, isSelected: true),
                        ],
                      ),
                    );
                  },
                  todayBuilder: (context, date, _) {
                    final events = _getEventsForDay(date);
                    return Container(
                      margin: const EdgeInsets.all(6),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${date.day}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (events.isNotEmpty) const SizedBox(height: 2),
                          if (events.isNotEmpty) _buildEventsMarker(events),
                        ],
                      ),
                    );
                  },
                  outsideBuilder: (context, date, _) {
                    final events = _getEventsForDay(date);
                    return Container(
                      margin: const EdgeInsets.all(6),
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${date.day}',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.5),
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          if (events.isNotEmpty) const SizedBox(height: 2),
                          if (events.isNotEmpty)
                            _buildEventsMarker(events, isOutside: true),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
