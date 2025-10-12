import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/timeline/data/models/time_line_model.dart';
import 'package:hr_wazen/features/timeline/data/remote/source/timeline_source.dart';
import 'package:hr_wazen/features/timeline/data/repository/timeline_repository.dart';

import 'package:injectable/injectable.dart';

@LazySingleton(as: TimelineRepository)
class TimelineRepositoryImpl implements TimelineRepository {
  TimelineRepositoryImpl(this._timelineSource);

  final TimelineSource _timelineSource;

  @override
  Future<Either<AppExceptions, ApiResponse<TimeLineModel>>>
  getTimeLine() async {
    try {
      final response = await _timelineSource.getTimeLine();
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }
}
