import 'package:dio/dio.dart';
import 'package:hr_wazen/features/reports_details/data/model/attendence_details.dart';
import 'package:hr_wazen/features/reports_details/data/model/financial_details.dart';
import 'package:hr_wazen/features/reports_details/data/model/holiday_details.dart';
import 'package:hr_wazen/features/reports_details/data/model/over_time_details.dart';
import 'package:hr_wazen/features/reports_details/data/model/permission_details.dart';
import 'package:hr_wazen/features/reports_details/data/remote/endpoints/report_details_endpoint.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'report_details_service.g.dart';

@RestApi()
@injectable
abstract class ReportDetailsService {
  @factoryMethod
  factory ReportDetailsService(Dio dio) = _ReportDetailsService;

  @GET(ReportDetailsEndpoint.getReportDetails)
  Future<PermissionDetails> getPermissionReportDetails(
      @Query('report_type') int reportId,
      @Query('date') String date,
      );

  @GET(ReportDetailsEndpoint.getReportDetails)
  Future<HolidayDetails> getHolidayReportDetails(
  @Query('report_type') int reportId,
  @Query('date') String date,
  );

  @GET(ReportDetailsEndpoint.getReportDetails)
  Future<FinancialDetails> getFinancialReportDetails(
      @Query('report_type') int reportId,
      @Query('date') String date,
      );

  @GET(ReportDetailsEndpoint.getReportDetails)
  Future<OverTimeDetails> getOverTimeReportDetails(
      @Query('report_type') int reportId,
      @Query('date') String date,
      );
  @GET(ReportDetailsEndpoint.getReportDetails)
  Future<AttendenceDetails> getAttendenceReportDetails(
      @Query('report_type') int reportId,
      @Query('date') String date,
      );
}