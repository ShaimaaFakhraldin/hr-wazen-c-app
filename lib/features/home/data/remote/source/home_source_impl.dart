import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/home/data/models/set_attendence_form.dart';
import 'package:hr_wazen/features/home/home.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: HomeSource)
class HomeSourceImpl implements HomeSource {
  HomeSourceImpl(this._homeService);

  final HomeService _homeService;

  @override
  Future<PaginatedResponse<List<String>>> getDashboardFeeds(
    DashboardFeedsRequest dashboardRequest,
  ) {
    return _homeService.getDashboardFeeds(dashboardRequest);
  }

  @override
  Future<GeneralApiResponseEntity> setAttendence(
    SetAttendenceForm setAttendenceFormData,
  ) {
    return _homeService.setAttendence(setAttendenceFormData);
  }
}
