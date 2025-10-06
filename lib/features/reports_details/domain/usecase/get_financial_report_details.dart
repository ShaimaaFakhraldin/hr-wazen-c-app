import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/reports_details/data/model/financial_details.dart';
import 'package:hr_wazen/features/reports_details/data/repository/report_details_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetFinancialReportDetailsUseCase {
  const GetFinancialReportDetailsUseCase(this._reportDetailsRepository);

  final ReportDetailsRepository _reportDetailsRepository;

  Future<Either<AppExceptions, FinancialDetails>> execute(
      int reportId,
      String date,
      ) {
    return _reportDetailsRepository.getFinancialReportDetails(reportId, date);
  }
}