import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/attendance/data/models/attend_summary_model.dart';
import 'package:hr_wazen/features/timeline/data/models/check_password_request.dart';
import 'package:hr_wazen/features/attendance/data/models/current_attendance_model.dart';
import 'package:hr_wazen/features/attendance/data/models/set_attendence_form.dart';
import 'package:hr_wazen/features/attendance/data/remote/services/attendance_service.dart';
import 'package:hr_wazen/features/attendance/data/remote/source/attendance_source.dart';

import 'package:injectable/injectable.dart';

@Injectable(as: AttendanceSource)
class AttendanceSourceImpl implements AttendanceSource {
  AttendanceSourceImpl(this._attendanceService);

  final AttendanceService _attendanceService;

  @override
  Future<ApiResponse<AttendSummaryModel>> getAttendSummary(
    String date,
  ) {
    return _attendanceService.getAttendSummary(date);
  }

  @override
  Future<GeneralApiResponseEntity> setAttendance(
    SetAttendenceForm setAttendenceFormData,
  ) {
    return _attendanceService.setAttendance(setAttendenceFormData);
  }

  @override
  Future<GeneralApiResponseEntity> setBreak(
    SetAttendenceForm setAttendenceFormData,
  ) {
    return _attendanceService.setBreak(setAttendenceFormData);
  }

  @override
  Future<ApiResponse<CurrentAttendanceModel>> getCurrentAttendance(
      String date,String time) {
    return _attendanceService.getCurrentAttendance(date,time);
  }


}
