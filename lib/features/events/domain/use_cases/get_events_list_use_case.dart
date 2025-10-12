import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/events/data/models/events_model.dart';
import 'package:hr_wazen/features/events/data/repository/events_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetEventsListUseCase {
  const GetEventsListUseCase(this._repository);

  final EventsRepository _repository;

  Future<Either<AppExceptions, ApiResponse<List<EventsModel>>>> execute() {
    return _repository.getNewsList();
  }
}
