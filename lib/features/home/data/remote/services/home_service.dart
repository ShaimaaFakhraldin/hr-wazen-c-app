import 'package:dio/dio.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/home/data/models/daily_model.dart';

import 'package:hr_wazen/features/home/home.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'home_service.g.dart';

@RestApi()
@injectable
abstract class HomeService {
  @factoryMethod
  factory HomeService(Dio dio) = _HomeService;

  @GET(HomeEndpoints.employeeHome)
  Future<ApiResponse<DailyModel>> getDashboardFeeds();
}
