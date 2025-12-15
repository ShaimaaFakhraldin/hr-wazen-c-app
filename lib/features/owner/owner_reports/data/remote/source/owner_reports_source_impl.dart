import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/credits_rate_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/document_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/owner_pagination_request.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: OwnerReportsSource)
class OwnerReportsSourceImpl implements OwnerReportsSource {
  OwnerReportsSourceImpl(this._service);

  final OwnerReportsService _service;

  @override
  Future<PaginatedResponse<List<AccountBalanceModel>>> getAccountBalancesList(
    RequestAccountBalanceModel request,
  ) {
    return _service.getAccountBalancesList(request);
  }

  @override
  Future<FilterAccountBalanceModel> getAccountBalancesFilter({
    required String levelNo,
  }) {
    return _service.getAccountBalancesFilter(levelNo);
  }

  @override
  Future<PaginatedResponse<List<AccountBalanceModel>>> getAccountStatementList(
    RequestAccountStatementModel request,
  ) {
    return _service.getAccountStatementList(request);
  }

  @override
  Future<FilterAccountStatementModel> getAccountStatementFilter() {
    return _service.getAccountStatementFilter();
  }

  @override
  Future<PaginatedResponse<List<SalesModel>>> getSalesList(
    RequestSalesModel request,
  ) {
    return _service.getSalesList(request);
  }

  @override
  Future<FilterSalesModel> getSalesFilter() {
    return _service.getSalesFilter();
  }

  @override
  Future<CreditsRateModel> getCreditStatistics() {
    return _service.getCreditsStatitstics();
  }

  @override
  Future<DocumentModel> getOwnerDocument(OwnerPaginationRequest ownerPaginationModel) {
  return _service.getOwnerDocuments(ownerPaginationModel);
  }
}
