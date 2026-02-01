import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/document_form.dart';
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
  Future<ApiResponse<FilterAccountBalanceModel>> getAccountBalancesFilter({
    required String levelNo,
  }) {
    return _service.getAccountBalancesFilter(levelNo);
  }

  @override
  Future<PaginatedResponse<List<AccountStatementModel>>>
  getAccountStatementList(
    RequestAccountStatementModel request,
  ) {
    return _service.getAccountStatementList(request);
  }

  @override
  Future<ApiResponse<FilterAccountStatementModel>> getAccountStatementFilter() {
    return _service.getAccountStatementFilter();
  }

  @override
  Future<PaginatedResponse<List<SalesModel>>> getSalesList(
    RequestSalesModel request,
  ) {
    return _service.getSalesList(request);
  }

  @override
  Future<ApiResponse<FilterSalesModel>> getSalesFilter() {
    return _service.getSalesFilter();
  }

  @override
  Future<CreditsRateModel> getCreditStatistics() {
    return _service.getCreditsStatitstics();
  }

  @override
  Future<DocumentModel> getOwnerDocument(
    OwnerPaginationRequest ownerPaginationModel,
  ) {
    return _service.getOwnerDocuments(ownerPaginationModel);
  }

  @override
  Future<ReportsFirstRecordModel> getFirstRecordReports() {
    return _service.getFirstRecordReports();
  }

  @override
  Future<FinancialTableModel> getFinancialTable(String date) {
    return _service.getFinancialTable(date);
  }

  @override
  Future<ApiResponse<dynamic>> changeDocumentStatus(DocumentForm documentFormModel) {
    return _service.changeDocumentStatus(documentFormModel);
  }
}
