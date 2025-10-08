import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/home/data/models/daily_model.dart';
import 'package:hr_wazen/features/home/home.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: HomeSource)
class HomeSourceImpl implements HomeSource {
  HomeSourceImpl(this._homeService);

  final HomeService _homeService;

  @override
  Future<ApiResponse<DailyModel>> getDashboardFeeds() {
    return _homeService.getDashboardFeeds();
  }

}
