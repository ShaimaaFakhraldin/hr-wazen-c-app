import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/credits_rate_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/document_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/owner_pagination_request.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';

abstract class OwnerReportsSource {
  Future<PaginatedResponse<List<AccountBalanceModel>>> getAccountBalancesList(
    RequestAccountBalanceModel request,
  );

  Future<FilterAccountBalanceModel> getAccountBalancesFilter({
    required String levelNo,
  });

  Future<PaginatedResponse<List<AccountBalanceModel>>> getAccountStatementList(
    RequestAccountStatementModel request,
  );

  Future<FilterAccountStatementModel> getAccountStatementFilter();

  Future<PaginatedResponse<List<SalesModel>>> getSalesList(
    RequestSalesModel request,
  );

  Future<FilterSalesModel> getSalesFilter();
  Future<CreditsRateModel> getCreditStatistics();

  Future<DocumentModel> getOwnerDocument(
      OwnerPaginationRequest ownerPaginationModel,
      );
}
