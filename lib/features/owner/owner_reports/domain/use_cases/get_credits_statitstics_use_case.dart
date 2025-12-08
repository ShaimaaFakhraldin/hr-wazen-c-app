import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/credits_rate_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetCreditsStatitsticsUseCase {
  GetCreditsStatitsticsUseCase(this._repository);

  final OwnerReportsRepository _repository;

  Future<Either<AppExceptions,CreditsRateModel>> execute() {
    return _repository.getCreditStatistics();
  }
}
