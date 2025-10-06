import 'package:hr_wazen/features/reports_details/data/model/permission_details.dart';
import 'package:hr_wazen/shared/report_details/report_details_model.dart';

class DetailsData{
  static List<ReportDetailsModel> getSampleReportDetails() {
    return [
      ReportDetailsModel(
        date: DateTime.now(),
        label: 'بدء الدوام',
        value: '08:55:23 ص: 08:55:23 م',
        type: 1,
      ),
       ReportDetailsModel(
          date:  DateTime.now(),
          label: 'بدء الإستراحة',
          value: '08:55:23 ص: 08:55:23 م',
          type: 2
      ),
       ReportDetailsModel(
          date:  DateTime.now(),
          label: 'نهاية الإستراحة',
          value: '08:55:23 ص: 08:55:23 م',
          type: 3
      ),
       ReportDetailsModel(
          date:  DateTime.now(),
          label: 'نهاية الدوام',
          value: '08:55:23 ص: 08:55:23 م',
          type: 4
      ),

    ];
  }
  static List<ReportDetailsModel> getReportDetailsForDate(DateTime date) {
    final allTasks = getSampleDetails();
    return allTasks.where((task) {
      return task.date.year == date.year &&
          task.date.month == date.month &&
          task.date.day == date.day;
    }).toList();
  }
  static List<ReportDetailsModel> getSampleDetails() {
    final today = DateTime.now();
    final tomorrow = today.add(const Duration(days: 1));
    final yesterday = today.subtract(const Duration(days: 1));
    final dayAfterTomorrow = today.add(const Duration(days: 2));
    final threeDaysAgo = today.subtract(const Duration(days: 3));
    final nextWeek = today.add(const Duration(days: 7));

   // final users = getSampleReportDetails();

    return [
      // Today's tasks
      ReportDetailsModel(
        date: today,
        label: 'بدء الدوام',
        value: '08:55:23 ص: 08:55:23 م',
        type: 1,
      ),
      ReportDetailsModel(
          date: today,
          label: 'بدء الإستراحة',
          value: '08:55:23 ص: 08:55:23 م',
          type: 2
      ),
       ReportDetailsModel(
          date: today,
          label: 'نهاية الإستراحة',
          value: '08:55:23 ص: 08:55:23 م',
          type: 3
      ),
       ReportDetailsModel(
          date: today,
          label: 'نهاية الدوام',
          value: '08:55:23 ص: 08:55:23 م',
          type: 4
      ),

      // Tomorrow's tasks
      ReportDetailsModel(
        date: tomorrow,
        label: 'بدء الدوام',
        value: '08:55:23 ص: 08:55:23 م',
        type: 1,
      ),
       ReportDetailsModel(
        date: tomorrow,
        label: 'بدء الدوام',
        value: '08:55:23 ص: 08:55:23 م',
        type: 1,
      ),

      // Yesterday's tasks
       ReportDetailsModel(
        date: yesterday,
        label: 'بدء الدوام',
        value: '08:55:23 ص: 08:55:23 م',
        type: 1,
      ),
       ReportDetailsModel(
          date: yesterday,
          label: 'بدء الإستراحة',
          value: '08:55:23 ص: 08:55:23 م',
          type: 2
      ),

      // Day after tomorrow
       ReportDetailsModel(
        date: dayAfterTomorrow,
        label: 'بدء الدوام',
        value: '08:55:23 ص: 08:55:23 م',
        type: 1,
      ),

      // Three days ago
       ReportDetailsModel(
        date: threeDaysAgo,
        label: 'بدء الدوام',
        value: '08:55:23 ص: 08:55:23 م',
        type: 1,
      ),
       ReportDetailsModel(
          date: threeDaysAgo,
          label: 'بدء الإستراحة',
          value: '08:55:23 ص: 08:55:23 م',
          type: 2
      ),

      // Next week
       ReportDetailsModel(
        date: nextWeek,
        label: 'بدء الدوام',
        value: '08:55:23 ص: 08:55:23 م',
        type: 1,
      ),

    ];
  }


  static List<PermissionDetailsData> getPermissionDetailsForDate(DateTime date) {
    final allTasks = getPermissionDetails();
    return allTasks.where((task) {
      return task.transactionDate == date.toString();
    }).toList();
  }
  static List<PermissionDetailsData> getPermissionDetails() {


    return [
      // Today's tasks
      PermissionDetailsData(
       typeName: '',
        startTime: '',
        startDate: ''
      ),
      PermissionDetailsData(
          typeName: '',
          startTime: '',
          startDate: ''
      ),

      PermissionDetailsData(
          typeName: '',
          startTime: '',
          startDate: ''
      ),
    ];
  }
}
/// Get tasks for a specific date
