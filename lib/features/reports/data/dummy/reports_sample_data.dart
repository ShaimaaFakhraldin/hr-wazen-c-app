


import 'package:hr_wazen/features/reports/data/models/reports_model.dart';

class ReportsData{
  static List<MonthAttendanceData> getReportsData(){
    return
      [
      MonthAttendanceData(
        month: 'june',
        year: '2025',
        delayValue: '44 hours',
        delayCurrent: 4,
        delayTotal: 5,
        absenceValue: '15 days',
        absenceCurrent: 15,
        absenceTotal: 20,
        attendanceTotal: 30,
        attendanceCurrent: 15,
        attendanceValue: '15 days',
        items: [
          AttendanceItem(label: "2000 ريال", value: "راتب / 15فبراير 2025", type:"1"),
          AttendanceItem(label: "2000 ريال", value: "خصومات / 15فبراير 2025", type:"2")
        ],

      ),
      MonthAttendanceData(
        month: 'July',
        year: '2025',
        delayValue: '4 hours',
        delayCurrent: 4,
        delayTotal: 5,
        absenceValue: '15 days',
        absenceCurrent: 15,
        absenceTotal: 20,
        attendanceTotal: 30,
        attendanceCurrent: 15,
        attendanceValue: '15 days', items: [],

      ),
    ];

  }

}