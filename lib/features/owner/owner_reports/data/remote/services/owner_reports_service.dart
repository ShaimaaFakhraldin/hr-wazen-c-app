import 'package:dio/dio.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/credits_rate_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/document_form.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/document_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/owner_pagination_request.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'owner_reports_service.g.dart';

@RestApi()
@injectable
abstract class OwnerReportsService {
  @factoryMethod
  factory OwnerReportsService(Dio dio) = _OwnerReportsService;

  @POST(OwnerReportsEndpoints.accountBalancesList)
  Future<PaginatedResponse<List<AccountBalanceModel>>> getAccountBalancesList(
    @Body() RequestAccountBalanceModel requestAccountBalanceModel,
  );

  @GET(OwnerReportsEndpoints.accountBalancesFilter)
  Future<ApiResponse<FilterAccountBalanceModel>> getAccountBalancesFilter(
    @Query('levelNo') String levelNo,
  );

  @POST(OwnerReportsEndpoints.accountStatementList)
  Future<PaginatedResponse<List<AccountStatementModel>>>
  getAccountStatementList(
    @Body() RequestAccountStatementModel requestAccountStatementModel,
  );

  @GET(OwnerReportsEndpoints.accountStatementFilter)
  Future<ApiResponse<FilterAccountStatementModel>> getAccountStatementFilter();

  @POST(OwnerReportsEndpoints.salesList)
  Future<PaginatedResponse<List<SalesModel>>> getSalesList(
    @Body() RequestSalesModel requestSalesModel,
  );

  @GET(OwnerReportsEndpoints.salesFilter)
  Future<ApiResponse<FilterSalesModel>> getSalesFilter();

  @GET(OwnerReportsEndpoints.creditsStatitstics)
  Future<CreditsRateModel> getCreditsStatitstics();

  @GET(OwnerReportsEndpoints.getDocuments)
  Future<DocumentModel> getOwnerDocuments(
      @Body() OwnerPaginationRequest ownerPaginationModel,
      );
  @GET(OwnerReportsEndpoints.firstRecord)
  Future<ReportsFirstRecordModel> getFirstRecordReports();

  @GET(OwnerReportsEndpoints.financialTable)
  Future<FinancialTableModel> getFinancialTable(
      @Query('date') String date,
      );
  @POST(OwnerReportsEndpoints.changeDocumentStatus)
  Future<ApiResponse<dynamic>> changeDocumentStatus(
      @Body() DocumentForm documentFormModel,
      );
}
