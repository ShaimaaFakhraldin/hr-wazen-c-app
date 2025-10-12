import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/events/data/models/events_model.dart';
import 'package:hr_wazen/features/events/data/remote/source/events_source.dart';
import 'package:hr_wazen/features/events/data/repository/events_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: EventsRepository)
class EventsRepositoryImpl implements EventsRepository {
  EventsRepositoryImpl(this._eventsSource);

  final EventsSource _eventsSource;

  @override
  Future<Either<AppExceptions, ApiResponse<dynamic>>> setSeeNews(
    Map<String, String> id,
  ) async {
    try {
      final response = await _eventsSource.setSeeNews(id);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, ApiResponse<List<EventsModel>>>>
  getNewsList() async {
    try {
      final response = await _eventsSource.getNewsList();
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }
}
