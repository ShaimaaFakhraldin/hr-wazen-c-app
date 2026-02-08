import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/attendance/data/models/attend_summary_model.dart';
import 'package:hr_wazen/features/timeline/data/models/check_password_request.dart';
import 'package:hr_wazen/features/attendance/data/models/current_attendance_model.dart';
import 'package:hr_wazen/features/attendance/data/models/set_attendence_form.dart';

abstract class AttendanceSource {
  Future<ApiResponse<AttendSummaryModel>> getAttendSummary(
    String date,
  );

  Future<GeneralApiResponseEntity> setAttendance(
    SetAttendenceForm setAttendenceFormData,
  );

  Future<GeneralApiResponseEntity> setBreak(
    SetAttendenceForm setAttendenceFormData,
  );

  Future<ApiResponse<CurrentAttendanceModel>> getCurrentAttendance(
      String date,
      String time,
  );


}
