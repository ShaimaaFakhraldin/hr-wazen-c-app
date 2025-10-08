import 'package:dio/dio.dart';
import 'package:hr_wazen/core/core.dart';

import 'package:hr_wazen/features/timeline/data/models/time_line_model.dart';
import 'package:hr_wazen/features/timeline/data/remote/endpoints/timeline_endpoints.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'timeline_service.g.dart';

@RestApi()
@injectable
abstract class TimelineService {
  @factoryMethod
  factory TimelineService(Dio dio) = _TimelineService;

  @GET(TimelineEndpoints.employeeHome)
  Future<ApiResponse<TimeLineModel>> getTimeLine();
}
