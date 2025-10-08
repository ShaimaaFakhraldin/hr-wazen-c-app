import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/features/home/data/models/daily_model.dart';
import 'package:injectable/injectable.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/home/home.dart';

@injectable
class GetDashboardFeedsUseCase {
  const GetDashboardFeedsUseCase(this._repository);

  final HomeRepository _repository;

  Future<Either<AppExceptions, ApiResponse<DailyModel>>> execute() {
    return _repository.getDashboardFeeds();
  }
}
