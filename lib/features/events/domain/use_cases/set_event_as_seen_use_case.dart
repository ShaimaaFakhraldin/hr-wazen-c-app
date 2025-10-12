import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/events/data/repository/events_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class EventSetAsSeenUseCase {
  const EventSetAsSeenUseCase(this._repository);

  final EventsRepository _repository;

  Future<Either<AppExceptions, ApiResponse<dynamic>>> execute(
    Map<String, String> id,
  ) {
    return _repository.setSeeNews(id);
  }
}
