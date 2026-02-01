import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/document_form.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';

abstract class OwnerReportsSource {
  Future<PaginatedResponse<List<AccountBalanceModel>>> getAccountBalancesList(
    RequestAccountBalanceModel request,
  );

  Future<ApiResponse<FilterAccountBalanceModel>> getAccountBalancesFilter({
    required String levelNo,
  });

  Future<PaginatedResponse<List<AccountStatementModel>>>
  getAccountStatementList(
    RequestAccountStatementModel request,
  );

  Future<ApiResponse<FilterAccountStatementModel>> getAccountStatementFilter();

  Future<PaginatedResponse<List<SalesModel>>> getSalesList(
    RequestSalesModel request,
  );

  Future<ApiResponse<FilterSalesModel>> getSalesFilter();

  Future<CreditsRateModel> getCreditStatistics();

  Future<DocumentModel> getOwnerDocument(
    OwnerPaginationRequest ownerPaginationModel,
  );

  Future<ReportsFirstRecordModel> getFirstRecordReports();

  Future<FinancialTableModel>getFinancialTable(String date);

  Future<ApiResponse<dynamic>> changeDocumentStatus(
       DocumentForm documentFormModel,
      );

}
