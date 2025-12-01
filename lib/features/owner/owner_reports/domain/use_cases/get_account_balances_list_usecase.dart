import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAccountBalancesListUseCase {
  GetAccountBalancesListUseCase(this._repository);

  final OwnerReportsRepository _repository;

  Future<Either<AppExceptions, PaginatedResponse<List<AccountBalanceModel>>>>
  execute(
    RequestAccountBalanceModel request,
  ) {
    return _repository.getAccountBalancesList(request);
  }
}
