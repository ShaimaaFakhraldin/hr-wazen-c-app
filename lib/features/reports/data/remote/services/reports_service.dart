import 'package:dio/dio.dart';
import 'package:hr_wazen/features/reports/data/models/reports_data_entity.dart';
import 'package:hr_wazen/features/reports/data/remote/endPoints/reports_endpoints.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'reports_service.g.dart';

@RestApi()
@injectable
abstract class ReportsService{
  @factoryMethod
  factory ReportsService(Dio dio) = _ReportsService;

  @GET(ReportsEndPoints.reportDataUrl)
  Future<ReportsDataEntity> getReports(@Query('report_type') int reportType);
}
