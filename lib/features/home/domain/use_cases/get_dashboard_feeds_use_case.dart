import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/home/home.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetDashboardFeedsUseCase {
  const GetDashboardFeedsUseCase(this._homeRepository);

  final HomeRepository _homeRepository;

  Future<Either<AppExceptions, PaginatedResponse<List<String>>>> execute({
    required DashboardFeedsRequest dashboardRequest,
  }) {
    return _homeRepository.getDashboardFeeds(dashboardRequest);
  }
}
