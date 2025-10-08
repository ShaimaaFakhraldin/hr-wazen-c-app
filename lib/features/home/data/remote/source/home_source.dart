import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/home/data/models/daily_model.dart';

abstract class HomeSource {
  Future<ApiResponse<DailyModel>> getDashboardFeeds();
}
