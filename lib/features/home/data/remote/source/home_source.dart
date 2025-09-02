import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/home/data/models/set_attendence_form.dart';
import 'package:hr_wazen/features/home/home.dart';

abstract class HomeSource {
  Future<PaginatedResponse<List<String>>> getDashboardFeeds(
    DashboardFeedsRequest dashboardRequest,
  );

  Future<GeneralApiResponseEntity> setAttendence(
      SetAttendenceForm setAttendenceFormData,
      );
}

