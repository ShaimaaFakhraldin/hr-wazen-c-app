import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/events/data/models/events_model.dart';

abstract class EventsRepository {
  Future<Either<AppExceptions, ApiResponse<List<EventsModel>>>> getNewsList();

  Future<Either<AppExceptions, ApiResponse<dynamic>>> setSeeNews(
    Map<String, String> id,
  );
}
