import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/reports_details/data/model/attendence_details.dart';
import 'package:hr_wazen/features/reports_details/data/model/financial_details.dart';
import 'package:hr_wazen/features/reports_details/data/model/holiday_details.dart';
import 'package:hr_wazen/features/reports_details/data/model/over_time_details.dart';
import 'package:hr_wazen/features/reports_details/data/model/permission_details.dart';
import 'package:hr_wazen/features/reports_details/data/remote/source/report_details_source.dart';
import 'package:hr_wazen/features/reports_details/data/repository/report_details_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ReportDetailsRepository)
class ReportDetailsRepositoryImpl implements ReportDetailsRepository {
  ReportDetailsRepositoryImpl(this._reportDetailsSource);

  final ReportDetailsSource _reportDetailsSource;

  @override
  Future<Either<AppExceptions, PermissionDetails>> getPermissionReportDetails(
    int reportId,
    String date,
  ) async {
    try {
      final response = await _reportDetailsSource.getPermissionReportDetails(
        reportId,
        date,
      );
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, HolidayDetails>> getHolidayReportDetails(
    int reportId,
    String date,
  ) async {
    try {
      final response = await _reportDetailsSource.getHolidayReportDetails(
        reportId,
        date,
      );
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, FinancialDetails>> getFinancialReportDetails(
    int reportId,
    String date,
  ) async {
    try {
      final response = await _reportDetailsSource.getFinancialReportDetails(
        reportId,
        date,
      );
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, OverTimeDetails>> getOverTimeReportDetails(
    int reportId,
    String date,
  ) async {
    try {
      final response = await _reportDetailsSource.getOverTimeReportDetails(
        reportId,
        date,
      );
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, AttendenceDetails>> getAttendeneReportDetails(
    int reportId,
    String date,
  ) async {
    try {
      final response = await _reportDetailsSource.getAttendenceReportDetails(
        reportId,
        date,
      );
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }
}
