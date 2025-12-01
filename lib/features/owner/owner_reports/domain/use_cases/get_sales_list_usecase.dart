import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetSalesListUseCase {
  GetSalesListUseCase(this._repository);

  final OwnerReportsRepository _repository;

  Future<Either<AppExceptions, PaginatedResponse<List<SalesModel>>>> execute(
    RequestSalesModel request,
  ) {
    return _repository.getSalesList(request);
  }
}
