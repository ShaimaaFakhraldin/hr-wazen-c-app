import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/timeline/data/models/time_line_model.dart';

abstract class TimelineRepository {
  Future<Either<AppExceptions, ApiResponse<TimeLineModel>>> getTimeLine();
}
