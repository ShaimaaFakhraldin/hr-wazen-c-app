import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/attendance/data/models/attendance_summary_model.dart';
import 'package:hr_wazen/features/home/data/models/daily_model.dart';

abstract class HomeRepository {
  Future<Either<AppExceptions, ApiResponse<DailyModel>>> getDashboardFeeds();
}
