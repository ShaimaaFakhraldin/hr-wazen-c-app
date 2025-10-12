import 'package:dio/dio.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/events/data/models/events_model.dart';
import 'package:hr_wazen/features/events/data/remote/endpoints/events_endpoints.dart';

import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'events_service.g.dart';

@RestApi()
@injectable
abstract class EventsService {
  @factoryMethod
  factory EventsService(Dio dio) = _EventsService;

  @GET(EventsEndpoints.getNews)
  Future<ApiResponse<List<EventsModel>>> getNewsList();

  @POST(EventsEndpoints.setSeeNews)
  Future<ApiResponse<dynamic>> setSeeNews(@Body() Map<String, String> id,
  );
}
