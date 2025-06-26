import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/home/home.dart';

abstract class HomeSource {
  Future<PaginatedResponse<List<String>>> getDashboardFeeds(
    DashboardFeedsRequest dashboardRequest,
  );
}
