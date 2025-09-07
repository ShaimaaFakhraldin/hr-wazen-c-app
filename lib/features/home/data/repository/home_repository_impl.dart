import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/home/home.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: HomeRepository)
class HomeRepositoryImpl implements HomeRepository {
  HomeRepositoryImpl(this._homeSource);

  final HomeSource _homeSource;

  @override
  Future<Either<AppExceptions, PaginatedResponse<List<String>>>>
  getDashboardFeeds(DashboardFeedsRequest dashboardRequest) async {
    try {
      final response = await _homeSource.getDashboardFeeds(dashboardRequest);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }
}
