import 'package:hr_wazen/features/reports_details/data/model/permission_details.dart';
abstract class ReportDetailsSource {
  Future<PermissionDetails> getPermissionReportDetails(int reportId, String date);
}