import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';

@injectable
class GetAccountBalancesFilterUseCase {
  GetAccountBalancesFilterUseCase(this._repository);

  final OwnerReportsRepository _repository;

  Future<Either<AppExceptions, ApiResponse<FilterAccountBalanceModel>>>
  execute({
    required String levelNo,
  }) {
    return _repository.getAccountBalancesFilter(levelNo: levelNo);
  }
}
