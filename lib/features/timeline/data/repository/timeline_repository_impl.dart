import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/timeline/data/models/check_password_request.dart';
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
      return Left(AppExceptions.getDioException(e));
    }
  }

  @override
  Future<Either<AppExceptions, GeneralApiResponseEntity>> checkPassword(
      CheckPasswordRequest checkPasswordRequest,
      ) async {
    try {
      final response = await _timelineSource.checkPassword(checkPasswordRequest);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }
}
