import 'package:dio/dio.dart';
import 'package:hr_wazen/core/core.dart';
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

  @POST(OwnerReportsEndpoints.accountBalancesFilter)
  Future<FilterAccountBalanceModel> getAccountBalancesFilter(
    @Query('levelNo') String levelNo,
  );

  @POST(OwnerReportsEndpoints.accountStatementList)
  Future<PaginatedResponse<List<AccountStatementModel>>> getAccountStatementList(
    @Body() RequestAccountStatementModel requestAccountStatementModel,
  );

  @POST(OwnerReportsEndpoints.accountStatementFilter)
  Future<FilterAccountStatementModel> getAccountStatementFilter();

  @POST(OwnerReportsEndpoints.salesList)
  Future<PaginatedResponse<List<SalesModel>>> getSalesList(
    @Body() RequestSalesModel requestSalesModel,
  );

  @POST(OwnerReportsEndpoints.salesFilter)
  Future<FilterSalesModel> getSalesFilter();

  @GET(OwnerReportsEndpoints.firstRecord)
  Future<ReportsFirstRecordModel> getFirstRecordReports();
}
