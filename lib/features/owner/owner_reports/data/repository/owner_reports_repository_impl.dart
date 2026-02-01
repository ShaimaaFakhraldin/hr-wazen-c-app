import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/credits_rate_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/document_form.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/document_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/owner_pagination_request.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: OwnerReportsRepository)
class OwnerReportsRepositoryImpl implements OwnerReportsRepository {
  OwnerReportsRepositoryImpl(this._source);

  final OwnerReportsSource _source;

  @override
  Future<Either<AppExceptions, PaginatedResponse<List<AccountBalanceModel>>>>
  getAccountBalancesList(RequestAccountBalanceModel request) async {
    try {
      final response = await _source.getAccountBalancesList(request);
      return Right(response);
    } catch (e) {
      return Left(AppExceptions.getDioException(e));
    }
  }

  @override
  Future<Either<AppExceptions, ApiResponse<FilterAccountBalanceModel>>>
  getAccountBalancesFilter({required String levelNo}) async {
    try {
      final response = await _source.getAccountBalancesFilter(levelNo: levelNo);
      return Right(response);
    } catch (e) {
      return Left(AppExceptions.getDioException(e));
    }
  }

  @override
  Future<Either<AppExceptions, PaginatedResponse<List<AccountStatementModel>>>>
  getAccountStatementList(RequestAccountStatementModel request) async {
    try {
      final response = await _source.getAccountStatementList(request);
      return Right(response);
    } catch (e) {
      return Left(AppExceptions.getDioException(e));
    }
  }

  @override
  Future<Either<AppExceptions, ApiResponse<FilterAccountStatementModel>>>
  getAccountStatementFilter() async {
    try {
      final response = await _source.getAccountStatementFilter();
      return Right(response);
    } catch (e) {
      return Left(AppExceptions.getDioException(e));
    }
  }

  @override
  Future<Either<AppExceptions, PaginatedResponse<List<SalesModel>>>>
  getSalesList(RequestSalesModel request) async {
    try {
      final response = await _source.getSalesList(request);
      return Right(response);
    } catch (e) {
      return Left(AppExceptions.getDioException(e));
    }
  }

  @override
  Future<Either<AppExceptions, ApiResponse<FilterSalesModel>>>
  getSalesFilter() async {
    try {
      final response = await _source.getSalesFilter();
      return Right(response);
    } catch (e) {
      return Left(AppExceptions.getDioException(e));
    }
  }

  @override
  Future<Either<AppExceptions, CreditsRateModel>> getCreditStatistics() async {
    try {
      final response = await _source.getCreditStatistics();
      return Right(response);
    } catch (e) {
      return Left(AppExceptions.getDioException(e));
    }
  }

  @override
  Future<Either<AppExceptions, DocumentModel>> getOwnerDocument(
    OwnerPaginationRequest ownerDocumentModel,
  ) async {
    try {
      print('PaginationReq:${ownerDocumentModel}');
      final response = await _source.getOwnerDocument(ownerDocumentModel);
      return Right(response);
    } catch (e) {
      return Left(AppExceptions.getDioException(e));
    }
  }

  @override
  Future<Either<AppExceptions, ReportsFirstRecordModel>>
  getFirstRecordReports() async {
    try {
      final response = await _source.getFirstRecordReports();
      return Right(response);
    } catch (e) {
      return Left(AppExceptions.getDioException(e));
    }
  }

  @override
  Future<Either<AppExceptions, FinancialTableModel>> getFinancialTable(
    String date,
  ) async {
    try {
      final response = await _source.getFinancialTable(date);
      return Right(response);
    } catch (e) {
      return Left(AppExceptions.getDioException(e));
    }
  }

  @override
  Future<Either<AppExceptions, ApiResponse<dynamic>>> changeDocumentStatus(DocumentForm documentFormModel) async{
      try {
        final response = await _source.changeDocumentStatus(documentFormModel);
        return Right(response);
      } catch (e) {
        return Left(AppExceptions.getDioException(e));
      }
  }
}
