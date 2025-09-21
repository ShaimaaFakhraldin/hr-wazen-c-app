
import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/reports/data/models/reports_data_entity.dart';
import 'package:hr_wazen/features/reports/data/repository/reports_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class ReportsUseCase {
  const ReportsUseCase(this._reportsRepository);

  final ReportsRepository _reportsRepository;

  Future<Either<AppExceptions, ReportsDataEntity>> execute({
    required int reportType,
  }) {
    return _reportsRepository.getReports(reportType);
  }
}
