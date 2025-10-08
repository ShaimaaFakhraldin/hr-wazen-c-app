import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/attendance/data/models/attendance_summary_model.dart';
import 'package:hr_wazen/features/attendance/data/models/get_current_attendence_model.dart';
import 'package:hr_wazen/features/attendance/data/models/set_attendence_form.dart';

abstract class AttendanceSource {
  Future<ApiResponse<AttendanceSummaryModel>> getAttendSummary(
    String date,
  );

  Future<GeneralApiResponseEntity> setAttendence(
    SetAttendenceForm setAttendenceFormData,
  );

  Future<GeneralApiResponseEntity> setBreak(
    SetAttendenceForm setAttendenceFormData,
  );

  Future<GetCurrentAttendenceModel> getCurrentAddress(
    String date,
  );
}
