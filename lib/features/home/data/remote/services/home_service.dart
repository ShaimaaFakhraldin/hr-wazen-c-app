import 'package:dio/dio.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/home/data/models/get_current_attendence_model.dart';
import 'package:hr_wazen/features/home/data/models/set_attendence_form.dart';
import 'package:hr_wazen/features/home/home.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'home_service.g.dart';

@RestApi()
@injectable
abstract class HomeService {
  @factoryMethod
  factory HomeService(Dio dio) = _HomeService;

  @GET(HomeEndpoints.dashboardFeeds)
  Future<PaginatedResponse<List<String>>> getDashboardFeeds(
    @Queries() DashboardFeedsRequest dashboardRequest,
  );
  @POST(HomeEndpoints.setAttendenceApi)
  Future<GeneralApiResponseEntity> setAttendence(
      @Body() SetAttendenceForm setAttendenceFormData);

  @POST(HomeEndpoints.setBreaks)
  Future<GeneralApiResponseEntity> setBreak(
      @Body() SetAttendenceForm setAttendenceFormData);
  
  @GET(HomeEndpoints.getCurrentAttendence)
  Future<GetCurrentAttendenceModel> getCurrentAttendence(
      @Query('date') String date,
      );
}
