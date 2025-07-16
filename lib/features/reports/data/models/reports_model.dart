import 'package:flutter/cupertino.dart';

class MonthAttendanceData {
  final String month;
  final String year;
  final String delayValue;
  final String absenceValue;
  final String attendanceValue;
  final int delayCurrent;
  final int delayTotal;
  final int absenceCurrent;
  final int absenceTotal;
  final int attendanceCurrent;
  final int attendanceTotal;
  final List<AttendanceItem> items;

  MonthAttendanceData({
      required this.delayValue,
      required this.absenceValue,
      required this.attendanceValue,
      required this.delayCurrent,
      required this.delayTotal,
      required this.absenceCurrent,
      required this.absenceTotal,
      required this.attendanceCurrent,
      required this.attendanceTotal,
      required this.month,
      required this.year,
      required this.items,
  });
}

class AttendanceItem {
  final String label;
  final String value;


  AttendanceItem({
    required this.label,
    required this.value,

  });
}