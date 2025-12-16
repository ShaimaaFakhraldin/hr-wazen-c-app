
import 'package:dio/dio.dart';
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'owner_timeline_service.g.dart';

@RestApi()
@injectable
abstract class OwnerTimelineService {
  @factoryMethod
  factory OwnerTimelineService(Dio dio) = _OwnerTimelineService;

  @GET(OwnerTimelineEndpoint.getFinancialSummary)
  Future<FinancialSummaryEntity> getOwnerFinancialSummary( );
  @GET(OwnerTimelineEndpoint.getDashBoardSummary)
  Future<DashboardSummary> getOwnerDashBoardSummary(
      @Query('date') String date,
      );
  @GET(OwnerTimelineEndpoint.getActiveClosedProjects)
  Future<ActiveClosedProjectsModel> getActiveClosedProjects( );

}
