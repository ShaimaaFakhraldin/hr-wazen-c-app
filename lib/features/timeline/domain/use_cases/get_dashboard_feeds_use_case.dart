import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/timeline/data/models/time_line_model.dart';
import 'package:hr_wazen/features/timeline/data/repository/timeline_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetDashboardFeedsUseCase {
  const GetDashboardFeedsUseCase(this._repository);

  final TimelineRepository _repository;

  Future<Either<AppExceptions, ApiResponse<TimeLineModel>>> execute() {
    return _repository.getTimeLine();
  }
}
