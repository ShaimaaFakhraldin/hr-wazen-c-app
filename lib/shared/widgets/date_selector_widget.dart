import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/data/dummy/sample_data.dart';
import 'package:hr_wazen/features/tasks/data/models/task_model.dart';
import 'package:hr_wazen/features/tasks/domain/enums/task_status_enum.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class DateSelectorWidget extends StatefulWidget {
  const DateSelectorWidget({
    required this.selectedDate,
    required this.onDateSelected,
    this.showHeader = true,
    this.isSingleMonth = false,
    super.key,
  });
  final DateTime selectedDate;
  final bool showHeader;
  final bool isSingleMonth;
  final void Function(
    DateTime selectedDay,
    DateTime focusedDay,
  )
  onDateSelected;

  @override
  State<DateSelectorWidget> createState() => _DateSelectorWidgetState();
}

class _DateSelectorWidgetState extends State<DateSelectorWidget> {
  late DateTime _focusedDay;
  late DateTime _selectedDay;
  late Map<DateTime, List<TaskModel>> _events;

  @override
  void initState() {
    super.initState();
    _selectedDay = widget.selectedDate;
    _focusedDay = widget.selectedDate;
    _events = _getEventsMap();
  }

  @override
  void didUpdateWidget(covariant DateSelectorWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!isSameDay(oldWidget.selectedDate, widget.selectedDate)) {
      setState(() {
        _selectedDay = widget.selectedDate;
        _focusedDay = widget.selectedDate;
      });
    }
  }

  Map<DateTime, List<TaskModel>> _getEventsMap() {
    final map = <DateTime, List<TaskModel>>{};
    for (final task in SampleData.getSampleTasks()) {
      final date = DateTime(task.date.year, task.date.month, task.date.day);
      if (map[date] == null) {
        map[date] = [];
      }
      map[date]!.add(task);
    }
    return map;
  }

  List<TaskModel> _getEventsForDay(DateTime day) {
    return _events[DateTime(day.year, day.month, day.day)] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            context.primary,
            context.primary.withValues(alpha: 0.9),
          ],
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            if (widget.isSingleMonth) ...[
              const SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        context.router.back();
                      },
                      child: const SizedBox(
                        width: 34,
                        height: 34,
                        child: Icon(
                          Icons.arrow_back,
                          color: AppColors.white,
                          size: 28,
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        Text(
                          getMonthName(
                            _focusedDay,
                            context.l10n.localeName,
                          ),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontFamily: 'Bahij TheSansArabic',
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
                    const SizedBox(
                      width: 34,
                      height: 34,
                    ),
                  ],
                ),
              ),
            ],
            // Custom header to match PDF design
            if (widget.showHeader && !widget.isSingleMonth)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        setState(() {
                          _focusedDay = DateTime(
                            _focusedDay.year,
                            _focusedDay.month - 1,
                          );
                        });
                      },
                      child: Container(
                        width: 34,
                        height: 34,
                        decoration: ShapeDecoration(
                          shape: RoundedRectangleBorder(
                            side: const BorderSide(
                              color: Color(0x59E4E4FA),
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Icon(
                          Icons.chevron_left,
                          color: AppColors.white,
                          size: 28,
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        Text(
                          getMonthName(
                            _focusedDay,
                            context.l10n.localeName,
                          ),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontFamily: 'Bahij TheSansArabic',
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
                    InkWell(
                      onTap: () {
                        setState(() {
                          _focusedDay = DateTime(
                            _focusedDay.year,
                            _focusedDay.month + 1,
                          );
                        });
                      },
                      child: Container(
                        width: 34,
                        height: 34,
                        decoration: ShapeDecoration(
                          shape: RoundedRectangleBorder(
                            side: const BorderSide(
                              color: Color(0x59E4E4FA),
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Icon(
                          Icons.chevron_right,
                          color: AppColors.white,
                          size: 28,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            else
              const SizedBox(
                height: 20,
              ),

            // Calendar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TableCalendar(
                firstDay: DateTime.utc(2020),
                lastDay: DateTime.utc(2030, 12, 31),
                focusedDay: _focusedDay,
                selectedDayPredicate: (day) {
                  return isSameDay(_selectedDay, day);
                },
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
                headerVisible: false, // We use custom header
                calendarStyle: CalendarStyle(
                  weekendTextStyle: const TextStyle(
                    color: AppColors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                  defaultTextStyle: const TextStyle(
                    color: AppColors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                  outsideTextStyle: TextStyle(
                    color: AppColors.white.withValues(alpha: 0.5),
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
                  selectedTextStyle: const TextStyle(
                    color: AppColors.lightPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  todayTextStyle: const TextStyle(
                    color: AppColors.white,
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
                          date,
                          events.cast<TaskModel>(),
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
                              color: AppColors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          if (events.isNotEmpty) const SizedBox(height: 2),
                          if (events.isNotEmpty)
                            _buildEventsMarker(date, events),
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
                            _buildEventsMarker(date, events, isSelected: true),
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
                        color: AppColors.white.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${date.day}',
                            style: const TextStyle(
                              color: AppColors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (events.isNotEmpty) const SizedBox(height: 2),
                          if (events.isNotEmpty)
                            _buildEventsMarker(date, events),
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
                              color: AppColors.white.withValues(alpha: 0.5),
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          if (events.isNotEmpty) const SizedBox(height: 2),
                          if (events.isNotEmpty)
                            _buildEventsMarker(date, events, isOutside: true),
                        ],
                      ),
                    );
                  },
                ),
                eventLoader: _getEventsForDay,
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildEventsMarker(
    DateTime date,
    List<TaskModel> events, {
    bool isSelected = false,
    bool isOutside = false,
  }) {
    final statusColors = <Color>{};
    for (final task in events) {
      switch (task.status) {
        case TaskStatusEnum.pending:
          statusColors.add(AppColors.warningOrange);
        case TaskStatusEnum.inProgress:
          statusColors.add(AppColors.warningOrange);
        case TaskStatusEnum.completed:
          statusColors.add(AppColors.successGreen);
        case TaskStatusEnum.cancelled:
          statusColors.add(AppColors.errorLight);
        case TaskStatusEnum.other:
          statusColors.add(AppColors.warningOrange);
      }
    }

    final colors = statusColors.take(3).toList(); // Show max 3 indicators

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: colors
          .map(
            (color) => Container(
              width: 4,
              height: 4,
              margin: const EdgeInsets.symmetric(horizontal: 1),
              decoration: BoxDecoration(
                color: isSelected
                    ? color
                    : (isOutside ? color.withValues(alpha: 0.5) : color),
                shape: BoxShape.circle,
              ),
            ),
          )
          .toList(),
    );
  }

  String getMonthName(DateTime date, String locale) {
    return DateFormat.MMMM(locale).format(date);
  }
}
