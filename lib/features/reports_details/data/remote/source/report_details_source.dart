import 'package:hr_wazen/features/reports_details/data/model/attendence_details.dart';
import 'package:hr_wazen/features/reports_details/data/model/financial_details.dart';
import 'package:hr_wazen/features/reports_details/data/model/holiday_details.dart';
import 'package:hr_wazen/features/reports_details/data/model/over_time_details.dart';
import 'package:hr_wazen/features/reports_details/data/model/permission_details.dart';
abstract class ReportDetailsSource {
  Future<PermissionDetails> getPermissionReportDetails(int reportId, String date);
  Future<HolidayDetails> getHolidayReportDetails(int reportId, String date);
  Future<FinancialDetails> getFinancialReportDetails(int reportId, String date);
  Future<OverTimeDetails> getOverTimeReportDetails(int reportId, String date);
  Future<AttendenceDetails> getAttendenceReportDetails(int reportId, String date);
}
