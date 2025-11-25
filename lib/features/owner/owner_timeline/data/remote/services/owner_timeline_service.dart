
import 'package:dio/dio.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/financial_summary_entity.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/remote/endpoints/owner_timeline_endpoints.dart';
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


}
