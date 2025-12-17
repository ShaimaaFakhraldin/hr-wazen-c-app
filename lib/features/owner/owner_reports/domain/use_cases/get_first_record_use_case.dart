import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetFirstRecordUseCase {
  GetFirstRecordUseCase(this._repository);

  final OwnerReportsRepository _repository;

  Future<Either<AppExceptions, ReportsFirstRecordModel>> execute() async {
    return _repository.getFirstRecordReports();
  }
}
