
import 'package:hr_wazen/features/reports_details/data/model/attendence_details.dart';
import 'package:hr_wazen/features/reports_details/data/model/financial_details.dart';
import 'package:hr_wazen/features/reports_details/data/model/holiday_details.dart';
import 'package:hr_wazen/features/reports_details/data/model/over_time_details.dart';
import 'package:hr_wazen/features/reports_details/data/model/permission_details.dart';
import 'package:hr_wazen/features/reports_details/data/remote/services/report_details_service.dart';
import 'package:hr_wazen/features/reports_details/data/remote/source/report_details_source.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ReportDetailsSource)
class ReportDetailsSourceImpl implements ReportDetailsSource {
  ReportDetailsSourceImpl(this._reportDetailsService);

  final ReportDetailsService _reportDetailsService;

  @override
  Future<PermissionDetails> getPermissionReportDetails(
    int reportId,
    String date,
  ) {
    return _reportDetailsService.getPermissionReportDetails(reportId, date);
  }

  @override
  Future<HolidayDetails> getHolidayReportDetails(int reportId, String date) {
    return _reportDetailsService.getHolidayReportDetails(reportId, date);
  }

  @override
  Future<FinancialDetails> getFinancialReportDetails(int reportId, String date) {
    return _reportDetailsService.getFinancialReportDetails(reportId, date);
  }

  @override
  Future<OverTimeDetails> getOverTimeReportDetails(int reportId, String date)  {
    return _reportDetailsService.getOverTimeReportDetails(reportId, date);
  }

  @override
  Future<AttendenceDetails> getAttendenceReportDetails(int reportId, String date) {
    // TODO: implement getAttendenceReportDetails
    return _reportDetailsService.getAttendenceReportDetails(reportId, date);
  }
}
