import 'package:dio/dio.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/attendance/data/models/attend_summary_model.dart';
import 'package:hr_wazen/features/timeline/data/models/check_password_request.dart';
import 'package:hr_wazen/features/attendance/data/models/current_attendance_model.dart';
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
  Future<ApiResponse<AttendSummaryModel>> getAttendSummary(
    @Query('date') String date,
  );

  @POST(AttendanceEndpoints.setAttendanceApi)
  Future<GeneralApiResponseEntity> setAttendance(
    @Body() SetAttendenceForm setAttendenceFormData,
  );

  @POST(AttendanceEndpoints.setBreaks)
  Future<GeneralApiResponseEntity> setBreak(
    @Body() SetAttendenceForm setAttendenceFormData,
  );

  @GET(AttendanceEndpoints.currentAttendance)
  Future<ApiResponse<CurrentAttendanceModel>> getCurrentAttendance(
    @Query('date') String date,
    @Query('time') String time,
  );

}
