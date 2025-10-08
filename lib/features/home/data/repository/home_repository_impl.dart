import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/home/data/models/daily_model.dart';
import 'package:hr_wazen/features/home/data/remote/source/home_source.dart';
import 'package:hr_wazen/features/home/data/repository/home_repository.dart';

import 'package:injectable/injectable.dart';

@LazySingleton(as: HomeRepository)
class HomeRepositoryImpl implements HomeRepository {
  HomeRepositoryImpl(this._homeSource);

  final HomeSource _homeSource;

  @override
  Future<Either<AppExceptions, ApiResponse<DailyModel>>>
  getDashboardFeeds() async {
    try {
      final response = await _homeSource.getDashboardFeeds();
      return Right(response);
    } catch (e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }
}
