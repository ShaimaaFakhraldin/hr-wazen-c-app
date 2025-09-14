import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/home/data/models/get_current_attendence_model.dart';
import 'package:hr_wazen/features/home/data/models/set_attendence_form.dart';
import 'package:hr_wazen/features/home/home.dart';

abstract class HomeRepository {
  Future<Either<AppExceptions, PaginatedResponse<List<String>>>>
  getDashboardFeeds(DashboardFeedsRequest dashboardRequest);

  Future<Either<AppExceptions, GeneralApiResponseEntity>>
  setAttendence(SetAttendenceForm setAttendenceForm);

  Future<Either<AppExceptions, GeneralApiResponseEntity>>
  setBreak(SetAttendenceForm setAttendenceForm);

  Future<Either<AppExceptions, GetCurrentAttendenceModel>>
  getCurrentAttendance(String date);
}
