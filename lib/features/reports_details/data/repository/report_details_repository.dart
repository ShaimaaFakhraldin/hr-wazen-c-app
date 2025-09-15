import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/reports_details/data/model/permission_details.dart';
abstract class ReportDetailsRepository {
  Future<Either<AppExceptions, PermissionDetails>> getPermissionReportDetails(
    int reportId,
    String date,
  );
}
