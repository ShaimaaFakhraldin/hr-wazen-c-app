import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/features/notification/data/repository/notification_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:hr_wazen/core/core.dart';

@injectable
class SetMarkAllAsSeenUseCase {
  const SetMarkAllAsSeenUseCase(this._repository);

  final NotificationRepository _repository;

  Future<Either<AppExceptions, ApiResponse<dynamic>>> execute(
    Map<String, List<int>> ids,
  ) {
    return _repository.setMarkAllAsSeen(ids);
  }
}
