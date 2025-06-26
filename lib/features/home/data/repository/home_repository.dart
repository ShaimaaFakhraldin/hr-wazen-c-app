import 'package:dartz/dartz.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/home/home.dart';

abstract class HomeRepository {
  Future<Either<AppExceptions, PaginatedResponse<List<String>>>>
  getDashboardFeeds(DashboardFeedsRequest dashboardRequest);
}
