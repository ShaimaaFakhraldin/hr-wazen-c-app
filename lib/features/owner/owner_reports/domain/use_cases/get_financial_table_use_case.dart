import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetFinancialTableUseCase {
  GetFinancialTableUseCase(this._repository);

  final OwnerReportsRepository _repository;

  Future<Either<AppExceptions, FinancialTableModel>> execute(String date)
  async {
    return _repository.getFinancialTable(date);
  }
}
