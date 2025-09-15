import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/reports_details/data/model/permission_details.dart';
import 'package:hr_wazen/features/reports_details/data/repository/report_details_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetPermissionReportDetailsUseCase {
  const GetPermissionReportDetailsUseCase(this._reportDetailsRepository);

  final ReportDetailsRepository _reportDetailsRepository;

  Future<Either<AppExceptions, PermissionDetails>> execute(
    int reportId,
    String date,
  ) {
    return _reportDetailsRepository.getPermissionReportDetails(reportId, date);
  }
}
