import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/document_form.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';

abstract class OwnerReportsRepository {
  Future<Either<AppExceptions, PaginatedResponse<List<AccountBalanceModel>>>>
  getAccountBalancesList(RequestAccountBalanceModel request);

  Future<Either<AppExceptions, ApiResponse<FilterAccountBalanceModel>>>
  getAccountBalancesFilter({
    required String levelNo,
  });

  Future<Either<AppExceptions, PaginatedResponse<List<AccountStatementModel>>>>
  getAccountStatementList(RequestAccountStatementModel request);

  Future<Either<AppExceptions, ApiResponse<FilterAccountStatementModel>>>
  getAccountStatementFilter();

  Future<Either<AppExceptions, PaginatedResponse<List<SalesModel>>>>
  getSalesList(RequestSalesModel request);

  Future<Either<AppExceptions, ApiResponse<FilterSalesModel>>> getSalesFilter();

  Future<Either<AppExceptions, CreditsRateModel>> getCreditStatistics();
  Future<Either<AppExceptions, DocumentModel>>
  getOwnerDocument(OwnerPaginationRequest ownerDocumentModel);
  Future<Either<AppExceptions, ReportsFirstRecordModel>>
  getFirstRecordReports();
  Future<Either<AppExceptions, FinancialTableModel>>
  getFinancialTable(String date);

  Future<Either<AppExceptions,ApiResponse<dynamic>>>
  changeDocumentStatus(DocumentForm documentFormModel);

}
