import 'package:dio/dio.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/attendance/data/models/attendance_summary_model.dart';
import 'package:hr_wazen/features/attendance/data/models/get_current_attendence_model.dart';
import 'package:hr_wazen/features/attendance/data/models/set_attendence_form.dart';
import 'package:hr_wazen/features/attendance/data/remote/endpoints/attendance_endpoints.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'attendance_service.g.dart';

@RestApi()
@injectable
abstract class AttendanceService {
  @factoryMethod
  factory AttendanceService(Dio dio) = _AttendanceService;

  @GET(AttendanceEndpoints.employeeAttendSummary)
  Future<ApiResponse<AttendanceSummaryModel>> getAttendSummary(
    @Query('date') String date,
  );

  @POST(AttendanceEndpoints.setAttendenceApi)
  Future<GeneralApiResponseEntity> setAttendence(
    @Body() SetAttendenceForm setAttendenceFormData,
  );

  @POST(AttendanceEndpoints.setBreaks)
  Future<GeneralApiResponseEntity> setBreak(
    @Body() SetAttendenceForm setAttendenceFormData,
  );

  @GET(AttendanceEndpoints.getCurrentAttendence)
  Future<GetCurrentAttendenceModel> getCurrentAttendence(
    @Query('date') String date,
  );
}
